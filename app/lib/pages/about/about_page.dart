import 'package:flutter/material.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/debug/debug_page.dart';
import 'package:localsend_app/widget/local_send_logo.dart';
import 'package:localsend_app/widget/responsive_list_view.dart';
import 'package:routerino/routerino.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final links = <(String, String)>[
      ('Donate / Support SGSS', 'https://donate-to-sgss.pages.dev/'),
      ('Join the community on Discord', 'https://discord.gg/sRdgEJmDwp'),
      ('Amazon Author Page', 'https://www.amazon.com/author/walusimbileon'),
      ('GitHub: Walusimbi-Leon', 'https://www.github.com/Walusimbi-Leon'),
      ('LinkedIn: Walusimbi Leon', 'https://www.linkedin.com/in/walusimbileon'),
      ('SGSS on LinkedIn', 'https://www.linkedin.com/company/sgss-org'),
      ('Email: walusimbileon2@gmail.com', 'mailto:walusimbileon2@gmail.com'),
      ('Source Code (GitHub)', 'https://github.com/English-Hub1/SGSS-Share-App'),
      ('Apache License 2.0', 'https://www.apache.org/licenses/LICENSE-2.0'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(t.aboutPage.title),
      ),
      body: ResponsiveListView(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        children: [
          const SizedBox(height: 20),
          const LocalSendLogo(withText: true),
          Text(
            '© ${DateTime.now().year} SGSS (Walusimbi Leon)',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Center(
            child: TextButton(
              onPressed: () async {
                await launchUrl(
                  Uri.parse('https://github.com/English-Hub1/SGSS-Share-App'),
                  mode: LaunchMode.externalApplication,
                );
              },
              child: const Text('SGSS Share App'),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Connect & Support SGSS', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...links.map(
                (item) => TextButton(
                  onPressed: () async {
                    await launchUrl(Uri.parse(item.$2), mode: LaunchMode.externalApplication);
                  },
                  child: Text(item.$1),
                ),
              ),
              TextButton(
                onPressed: () async {
                  await context.push(() => const LicensePage());
                },
                child: const Text('License Notices'),
              ),
              TextButton(
                onPressed: () async {
                  await context.push(() => const DebugPage());
                },
                child: const Text('Debugging'),
              ),
            ],
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}
