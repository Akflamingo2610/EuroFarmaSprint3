import 'package:flutter/material.dart';
import 'package:sprint_3/models/project.dart';

class ProjectCustomizationCard extends StatelessWidget {
  final Project project;
  final bool isSelected;
  final VoidCallback onTap;

  const ProjectCustomizationCard({
    super.key,
    required this.project,
    required this.isSelected,
    required this.onTap,
  });

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'inovação':
        return Icons.lightbulb; // Lâmpada para inovação
      case 'pesquisa':
        return Icons.science; // Ciência para pesquisa
      case 'desenvolvimento':
        return Icons.code; // Código para desenvolvimento
      case 'melhoria':
        return Icons.trending_up; // Tendência de alta para melhoria
      default:
        return Icons.work; // Ícone padrão de trabalho
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[800],
          borderRadius: BorderRadius.circular(12),
          border: isSelected ? Border.all(color: Colors.blue, width: 3) : null,
        ),
        child: Padding(
          padding: const EdgeInsets.all(6.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Logo circular com ícone da categoria
              Center(
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey[600],
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(
                      _getCategoryIcon(project.category),
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),

              // Categoria
              Text(
                project.category,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              // Nome do projeto
              Text(
                'Projeto: ${project.name}',
                style: const TextStyle(color: Colors.white70, fontSize: 9),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              // Rating e interações
              Text(
                '${project.rating.toStringAsFixed(1)} - ${project.interactions} interações',
                style: const TextStyle(color: Colors.white70, fontSize: 8),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              // Área responsável
              Text(
                project.responsibleArea,
                style: const TextStyle(color: Colors.white70, fontSize: 8),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              // Status
              Text(
                'Status: ${project.status}',
                style: const TextStyle(color: Colors.white70, fontSize: 8),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              const Spacer(),

              // Botão Escolher Projeto
              GestureDetector(
                onTap: onTap,
                child: Container(
                  width: double.infinity,
                  height: 20,
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.red : Colors.green,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      'Escolher Projeto',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 7,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
