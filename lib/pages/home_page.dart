import 'package:flutter/material.dart';
import '../data/routes_data.dart';
import '../models/route_model.dart';
import '../routes/app_routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rive Animations'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.deepPurple, Colors.purple],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: RoutesData.routes.length,
          itemBuilder: (context, index) {
            final route = RoutesData.routes[index];
            final isImplemented = AppRoutes.hasRoute(route.route);
            return _buildRouteCard(context, route, isImplemented);
          },
        ),
      ),
    );
  }

  Widget _buildRouteCard(BuildContext context, RouteModel route, bool isImplemented) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: isImplemented ? 8 : 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: isImplemented ? () {
          Navigator.pushNamed(context, route.route);
        } : null,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isImplemented 
                ? [Colors.white, Colors.grey.shade50]
                : [Colors.grey.shade300, Colors.grey.shade400],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isImplemented 
                        ? Colors.deepPurple.withOpacity(0.1)
                        : Colors.grey.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      route.icon,
                      color: isImplemented ? Colors.deepPurple : Colors.grey,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      route.title,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isImplemented ? Colors.deepPurple : Colors.grey,
                      ),
                    ),
                  ),
                  if (isImplemented)
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.deepPurple.withOpacity(0.6),
                      size: 20,
                    )
                  else
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Próximamente',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                route.description,
                style: TextStyle(
                  fontSize: 16,
                  color: isImplemented ? Colors.grey.shade700 : Colors.grey.shade600,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}