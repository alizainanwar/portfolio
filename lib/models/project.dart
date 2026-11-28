/// A single portfolio project.
class Project {
  const Project({
    required this.title,
    required this.description,
    required this.techs,
    required this.type,
    this.link,
  });

  final String title;
  final String description;
  final List<String> techs;
  final String type; // e.g. Client, University, Personal
  final String? link;
}
