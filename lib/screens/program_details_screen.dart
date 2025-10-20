import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/auth_provider.dart';
import '../providers/program_provider.dart';
import '../config/theme.dart';
import '../widgets/custom_button.dart';
import '../models/program.dart';

class ProgramDetailsScreen extends StatefulWidget {
  const ProgramDetailsScreen({super.key});

  @override
  State<ProgramDetailsScreen> createState() => _ProgramDetailsScreenState();
}

class _ProgramDetailsScreenState extends State<ProgramDetailsScreen> {
  bool _isRegistering = false;
  bool _isRegistered = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final programId = ModalRoute.of(context)!.settings.arguments as String;
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final programProvider =
        Provider.of<ProgramProvider>(context, listen: false);

    _isRegistered = programProvider.isUserRegistered(
      authProvider.currentUser!.id,
      programId,
    );
  }

  Future<void> _handleRegistration(String programId) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final programProvider =
        Provider.of<ProgramProvider>(context, listen: false);

    setState(() => _isRegistering = true);

    final success = await programProvider.registerForProgram(
      authProvider.currentUser!.id,
      programId,
    );

    setState(() => _isRegistering = false);

    if (success && mounted) {
      setState(() => _isRegistered = true);

      // Show success dialog
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F5E9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  size: 48,
                  color: Color(0xFF4CAF50),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Success!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Registration Confirmed!',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "You're all set!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textMedium,
                ),
              ),
              const SizedBox(height: 20),
              CustomButton(
                text: 'View My Programs',
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  Navigator.pushNamed(context, '/profile');
                },
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back to Details'),
              ),
            ],
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final programId = ModalRoute.of(context)!.settings.arguments as String;
    final programProvider = Provider.of<ProgramProvider>(context);
    final program = programProvider.getProgramById(programId);

    if (program == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(
          child: Text('Program not found'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Program Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // TODO: Implement share
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Program Banner Section
            Container(
              width: double.infinity,
              height: 160,
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color:
                        const Color.fromARGB(255, 9, 27, 78).withOpacity(0.30),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
                image: const DecorationImage(
                  image: AssetImage('assets/images/social_media_banner.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      const Color.fromARGB(255, 43, 53, 194).withOpacity(0.6),
                      const Color.fromARGB(0, 52, 64, 177),
                    ],
                  ),
                ),
                padding: const EdgeInsets.all(20),
                alignment: Alignment.bottomLeft,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Program Details',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Boost your digital skills & grow your marketing experience',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    program.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark,
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Description Section
                  _buildSection(
                    icon: Icons.description,
                    title: 'DESCRIPTION',
                    child: Text(
                      program.description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textDark,
                        height: 1.6,
                      ),
                    ),
                  ),

                  // Duration Section
                  _buildSection(
                    icon: Icons.access_time,
                    title: 'DURATION & COMMITMENT',
                    child: Text(
                      '${program.duration} | ${program.durationHours}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textDark,
                      ),
                    ),
                  ),

                  // Start Date Section
                  _buildSection(
                    icon: Icons.calendar_today,
                    title: 'START DATE',
                    child: Text(
                      DateFormat('MMMM dd, yyyy').format(program.startDate),
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textDark,
                      ),
                    ),
                  ),

                  // Skills Section
                  _buildSection(
                    icon: Icons.psychology,
                    title: 'SKILLS YOU\'LL GAIN',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: program.skills.map((skill) {
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: LinearGradient(
                                  colors: [
                                    const Color(0xFF4FC3F7).withOpacity(0.9),
                                    const Color.fromARGB(255, 137, 106, 247)
                                        .withOpacity(0.9),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF0288D1)
                                        .withOpacity(0.25),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.star,
                                      color: Colors.white, size: 16),
                                  const SizedBox(width: 6),
                                  Text(
                                    skill,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),

                  // Rewards Section
                  _buildSection(
                    icon: Icons.emoji_events,
                    title: 'WHAT YOU\'LL EARN',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            if (program.rewards.badge)
                              _buildRewardCard(
                                icon: Icons.military_tech,
                                color: const Color(0xFFFFD54F),
                                title: 'Digital Badge',
                                description:
                                    'Show off your verified achievement',
                              ),
                            _buildRewardCard(
                              icon: Icons.star,
                              color: const Color(0xFF4FC3F7),
                              title: '${program.rewards.points} Points',
                              description:
                                  'Earn micro-scholarship points for your effort',
                            ),
                            if (program.rewards.certificate)
                              _buildRewardCard(
                                icon: Icons.workspace_premium,
                                color: const Color(0xFF81C784),
                                title: 'Certificate',
                                description:
                                    'Receive a professional certificate on completion',
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Organization
                  _buildSection(
                    icon: Icons.business,
                    title: 'ORGANIZATION',
                    child: Text(
                      program.organizationName,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textDark,
                      ),
                    ),
                  ),

                  // Spots Available
                  if (program.isAlmostFull)
                    Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF3E0),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.warning_amber_rounded,
                            color: Color(0xFFF57C00),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Only ${program.spotsRemaining} spots remaining!',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFF57C00),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 20),

                  // Action Buttons
                  if (_isRegistered)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.check_circle,
                            color: Color.fromARGB(255, 71, 201, 76),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'You are registered for this program',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2E7D32),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Column(
                      children: [
                        CustomButton(
                          text: 'Register Now',
                          onPressed: () => _handleRegistration(program.id),
                          isLoading: _isRegistering,
                        ),
                        const SizedBox(height: 10),
                        CustomButton(
                          text: 'Save for Later',
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Program saved to your list!'),
                              ),
                            );
                          },
                          isOutlined: true,
                          icon: Icons.bookmark_border,
                        ),
                      ],
                    ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: AppTheme.textMedium),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.textMedium,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

Widget _buildRewardCard({
  required IconData icon,
  required Color color,
  required String title,
  required String description,
}) {
  return Container(
    width: 160,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: color.withOpacity(0.25),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ],
      border: Border.all(color: color.withOpacity(0.3)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          description,
          style: const TextStyle(
            color: AppTheme.textDark,
            fontSize: 12,
            height: 1.4,
          ),
        ),
      ],
    ),
  );
}
