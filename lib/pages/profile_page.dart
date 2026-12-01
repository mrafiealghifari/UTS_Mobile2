
import 'package:flutter/material.dart';

import '../models/profile.dart';
import '../widgets/info_card.dart';
import '../widgets/section_title.dart';
import '../widgets/skill_item.dart';
import '../widgets/hobby_item.dart';

class ProfilPage extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const ProfilPage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {

    // Data profil mahasiswa
    final profile = Profile(
      nama: 'Muhammad Rafie Al Ghifari',
      nim: '240123456',
      jurusan: 'Teknik Informatika',
      email: 'rafie@email.com',
      telepon: '081234567890',
      hobi: [
        'Gaming',
        'Programming',
        'Reading',
        'Music',
      ],
      skill: [
        'Flutter',
        'Java',
        'Dart',
        'Networking',
        'UI Design',
        'Database',
      ],
      status: StudentStatus.active,
    );

    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(
            onPressed: onToggleTheme,
            icon: Icon(
              isDarkMode
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            tooltip: 'Ganti tema',
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // HEADER PROFIL
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        colorScheme.primary,
                        colorScheme.secondary,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                Positioned(
                  top: 15,
                  right: 20,
                  child: Icon(
                    Icons.person,
                    size: 80,
                    color: Colors.white.withValues(alpha: 0.15),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .scaffoldBackgroundColor,
                    shape: BoxShape.circle,
                  ),
                  child: CircleAvatar(
                    radius: 55,
                    backgroundColor: colorScheme.primary,
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/profile.jpg',
                        width: 110,
                        height: 110,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // IDENTITAS MAHASISWA
            Center(
              child: Column(
                children: [
                  Text(
                    profile.nama,
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    profile.nim,
                    style: TextStyle(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Chip(
                    avatar: const Icon(
                      Icons.verified,
                      color: Colors.green,
                      size: 18,
                    ),
                    label: Text(profile.statusText),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.school, size: 18),
                      const SizedBox(width: 6),
                      Text(profile.jurusan),
                    ],
                  ),
                ],
              ),
            ),

            // INFORMASI KONTAK
            const SectionTitle(
              title: 'Informasi Kontak',
            ),

            InfoCard(
              icon: Icons.email,
              title: 'Email',
              value: profile.email,
            ),

            InfoCard(
              icon: Icons.phone,
              title: 'Nomor Telepon',
              value: profile.telepon,
            ),

            InfoCard(
              icon: Icons.school,
              title: 'Program Studi',
              value: profile.jurusan,
            ),

            // HOBI
            const SectionTitle(
              title: 'Hobi Saya',
            ),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: profile.hobi.length,
              itemBuilder: (context, index) {
                return HobbyItem(
                  hobby: profile.hobi[index],
                );
              },
            ),

            // SKILL
            const SectionTitle(
              title: 'Kemampuan Saya',
            ),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: profile.skill.length,
              gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount:
                    MediaQuery.of(context).size.width > 600
                        ? 3
                        : 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                mainAxisExtent: 105,
              ),
              itemBuilder: (context, index) {
                return SkillItem(
                  skill: profile.skill[index],
                );
              },
            ),

            const SizedBox(height: 25),

            Center(
              child: Text(
                'Created with Flutter',
                style: TextStyle(
                  color: colorScheme.onSurface
                      .withValues(alpha: 0.6),
                  fontSize: 12,
                ),
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
