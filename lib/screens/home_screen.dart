import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/api_service.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import '../widgets/meal_card.dart';

class HomeScreen extends StatefulWidget {
  final String studentName;
  final String studentId;

  const HomeScreen({
    super.key,
    required this.studentName,
    required this.studentId,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Meal> _meals = [];
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final meals = await ApiService.getRandomMeals(count: 10);
      setState(() {
        _meals = meals;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceAll('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'TH3 - ${widget.studentName} - ${widget.studentId}',
          style: const TextStyle(fontSize: 16),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: _loadMeals,
        color: Colors.orange,
        child: _buildBody(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _loadMeals,
        child: const Icon(Icons.refresh),
      ),
    );
  }

  Widget _buildBody() {
    // Trạng thái Loading
    if (_isLoading) {
      return const LoadingWidget();
    }

    // Trạng thái Error
    if (_errorMessage.isNotEmpty) {
      return AppErrorWidget(message: _errorMessage, onRetry: _loadMeals);
    }

    // Trạng thái Success - Danh sách trống
    if (_meals.isEmpty) {
      return const Center(child: Text('Không có món ăn nào'));
    }

    // Trạng thái Success - Hiển thị danh sách
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(top: 8, bottom: 80),
      itemCount: _meals.length,
      itemBuilder: (context, index) {
        return MealCard(meal: _meals[index]);
      },
    );
  }
}
