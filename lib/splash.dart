import 'package:flutter/material.dart';

class PandaSplashPage extends StatefulWidget {
  const PandaSplashPage({super.key});

  @override
  State<PandaSplashPage> createState() => _PandaSplashPageState();
}

class _PandaSplashPageState extends State<PandaSplashPage> {
  @override
  void initState() {
    super.initState();

    // 3초 뒤 홈 화면으로 이동
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color(0xFF8EDBFF), // 기본 배경색
      body: Stack(
        children: [
          /// 🌤 하늘 배경 (전체)
          Positioned.fill(
            child: Image.asset(
              'assets/images/bg.png', // 👉 네 이미지 경로에 맞게 변경
              fit: BoxFit.cover,
            ),
          ),

          /// 🐼 중앙 텍스트 + 팬다
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🎉 타이틀 문구
                Column(
                  children: const [
                    Text(
                      '다 있다,',
                      style: TextStyle(
                        fontSize: 32,
                        color: Colors.pink,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      '다 판다!',
                      style: TextStyle(
                        fontSize: 36,
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        shadows: [
                          Shadow(
                            offset: Offset(2, 2),
                            blurRadius: 3,
                            color: Colors.black54,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // 🐼 팬다 이미지
                Image.asset(
                  'assets/images/logo.png', // 👉 네 팬다 이미지 경로
                  width: 120,
                  height: 120,
                ),
              ],
            ),
          ),

          /// 🔻 하단 문구
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: const Text(
              '쇼핑의 시작과 끝, 판다',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black87,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
