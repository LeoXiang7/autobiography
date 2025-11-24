import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

final player=AudioPlayer()..setReleaseMode(ReleaseMode.loop);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  final tabs=[
    Screen1(),
    Screen2(),
    Screen3(),
    Screen4(),
  ];

  int previousIndex=0;
  int currentIndex=0;

  @override
  Widget build(BuildContext context) {
    if (currentIndex==0) player.play(AssetSource("1.mp3"));
    return Scaffold(
      appBar: AppBar(
        title: Text("我的自傳 由我書寫"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: tabs[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
                             type: BottomNavigationBarType.fixed,
                             backgroundColor: Colors.red,
                             selectedItemColor: Colors.white,
                             selectedFontSize: 18,
                             unselectedFontSize: 14,
                             iconSize: 30,
                             currentIndex: currentIndex,
                             items: [
                               BottomNavigationBarItem(icon: currentIndex==0? Image.asset('assets/xiangyu.jpg', width: 40, height: 40,):Image.asset('assets/xiangyu.jpg', width: 30, height: 30,), label:"自我介紹",),
                               BottomNavigationBarItem(icon: currentIndex==1? Image.asset('assets/read.jpg', width: 40, height: 40,):Image.asset('assets/read.jpg', width: 30, height: 30,), label:"學習歷程",),
                               BottomNavigationBarItem(icon: currentIndex==2? Image.asset('assets/plan.jpg', width: 40, height: 40,):Image.asset('assets/plan.jpg', width: 30, height: 30,), label:"學習計畫",),
                               BottomNavigationBarItem(icon: currentIndex==3? Image.asset('assets/mic.jpg', width: 40, height: 40,):Image.asset('assets/mic.jpg', width: 30, height: 30,), label:"專業方向",),
                             ],
                             onTap: (index) {
                               setState(() {
                                 previousIndex=currentIndex;
                                 currentIndex=index;
                                 if (index==0) {
                                    if (previousIndex==currentIndex) player.resume();
                                    player.stop();
                                    player.play(AssetSource("1.mp3"));
                                 }
                                 if (index==1) {
                                   if (previousIndex==currentIndex) player.resume();
                                   player.stop();
                                   player.play(AssetSource("2.mp3"));
                                 }
                                 if (index==2) {
                                   if (previousIndex==currentIndex) player.resume();
                                   player.stop();
                                   player.play(AssetSource("3.mp3"));
                                 }
                                 if (index==3) {
                                   if (previousIndex==currentIndex) player.resume();
                                   player.stop();
                                   player.play(AssetSource("4.mp3"));
                                 }
                               });
                             },
                           ),
    );
  }
}

class Screen1 extends StatelessWidget {
  Screen1({super.key});

  String s1="我叫莊翔宇，來自高雄。成長於南部城市，我擁有溫暖、直率，也帶點堅持的個性。"
      "\n  一路走來，我的興趣、價值觀與人生方向，因為經歷而不斷重新塑形，而不變的是— 我一直在努力理解自己、成為自己都喜歡的自己。"
      "\n  籃球 — 仍然熱愛的運動：曾是資工系籃成員，後來因故退出，但我始終熱愛籃球。雖不再參加比賽或系隊，我仍會在課餘時間打球，享受那種專注、流動、釋放壓力的感覺。"
      "\n  搖滾音樂社 — 舞台下的成長：大一就進入社團，這像是一個小型社會，體驗著人情世故，但也懂得其中的險惡。"
  ;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          //標題
          Padding(
            padding: EdgeInsets.fromLTRB(30, 20, 30, 20),
            child: Text("Who am I", style: TextStyle(fontSize: 32,
                                                     fontWeight: FontWeight.bold),
                   ),
          ),
          //自傳部分
          Container(
            padding: EdgeInsets.all(20),
            margin: EdgeInsets.fromLTRB(30, 0, 30, 30),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 3,),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(color: Colors.amberAccent, offset: Offset(6,6)),
              ],
            ),
            child: Text(s1, style: TextStyle(fontSize: 20,)),
          ),
          SizedBox(height: 15),
          Container(
            color: Colors.black,
            child: Image.asset('assets/xiangyu.jpg'),
            width: 200,
            height: 200,
          ),
          SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.purple, width: 2, style: BorderStyle.solid),
                  borderRadius: BorderRadius.circular(30),
                  image: DecorationImage(image: AssetImage('assets/read.jpg'), fit: BoxFit.cover),
                ),
              ),
              //SizedBox(width: 10,),
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.purple, width: 2, style: BorderStyle.solid),
                  borderRadius: BorderRadius.circular(30),
                  image: DecorationImage(image: AssetImage('assets/plan.jpg'), fit: BoxFit.cover),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class Screen2 extends StatelessWidget {
  Screen2({super.key});

  final String learningPath =
      "【大一：初出茅廬】\n"
      "從「數位邏輯設計」、「計算機概論」、「微積分」、「計算機程式設計」、「計算機結構」、「網際網路暨應用」，開啟了的大學生活。"
      "透過「互動式網頁程式設計」、「組合語言程式設計」等選修課，讓我回到電腦前的解bug痛苦循環。"
      "因此修了不同通識來解決我內心的痛苦，像是「音樂賞析」、「性別與法律」、「世界風情」、「服務創新」\n\n"


      "【大二：玩了社團，低空飛過】\n"
      "「物件導向程式設計」、「資料結構」、「離散數學」、「線性代數」、「計算機網路」、「機率與統計」、「微處理機」，滿滿的必修填滿了我的課表。"
      "「物件導向程式設計實習」、「資料結構實務」、「系統程式」、「視窗程式設計」等選修課，種種的課堂，形成了我朝九晚五的生活，多加了社團，慢慢地讓我家變成了像飯店一樣的地方。"
      "為了早點修滿學分，瘋狂的我還有通識「溝通與表達」、「情緒管理與壓力調適」、「心理學與教育」\n\n"

      "【大三：堂堂硬到不行的課業】\n"
      "進入更專業的領域，我修了「作業系統」與「資料庫」、「演算法」、「實務專題」、「網際網路協定」、「資料壓縮」、「數位影像處裡」、「APP程式設計」，掌握了系統資源管理與資料儲存設計（ERD）。\n\n"

      "【大四：待續...】\n";

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(30, 20, 30, 20),
            child: Text("Learning Journey",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            padding: EdgeInsets.all(20),
            margin: EdgeInsets.fromLTRB(20, 0, 20, 30),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.blueAccent, width: 3),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(color: Colors.grey.withOpacity(0.5), blurRadius: 10, offset: Offset(5, 5)),
              ],
            ),
            child: Text(
              learningPath,
              style: TextStyle(fontSize: 18, height: 1.5),
              textAlign: TextAlign.justify,
            ),
          ),
          SizedBox(height: 20),
          // 這裡可以放一張與學習相關的圖片，例如修課地圖或專題照片
          Container(
            width: 250,
            height: 150,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/read.jpg'), // 確保此圖片存在
                  fit: BoxFit.cover
              ),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}

class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 20),
          // 大一
          _buildYearSection(
            title: "大一時期",
            items: [
              "1. 了解自己",
              "2. 進入社團",
              "3. 做一大堆之前沒辦法做的事 (夜唱、玩到半夜才回家、吃消夜...)"
            ],
            color: Colors.lightBlue.shade100,
          ),
          // 大二
          _buildYearSection(
            title: "大二時期",
            items: [
              "1. 檢查學業進度",
              "2. 當上社團公關",
              "3. 顧好自己的心情",
              "4. 學習活動和人與人的互動"
            ],
            color: Colors.orange.shade100,
          ),
          // 大三
          _buildYearSection(
            title: "大三時期",
            items: [
              "1. 當學弟妹的榜樣",
              "2. 變成穩、成熟",
              "3. 將時間合理規劃，並盡力達成",
              "4. 做一個能做出決定的人",
              "5. 畢業門檻考過它"
            ],
            color: Colors.green.shade100,
          ),
          // 大四
          _buildYearSection(
            title: "大四時期",
            items: [
              "1. 打工或實習",
              "2. 完成所有學分",
              "3. 準備當兵",
              "4. 別讓青春留白"
            ],
            color: Colors.purple.shade100,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // 建立每個年度區塊的共用函式
  Widget _buildYearSection({required String title, required List<String> items, required Color color}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      padding: const EdgeInsets.all(15),
      width: double.infinity, // 讓寬度填滿
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black12, width: 2),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.5), // 使用帶有透明度的背景色作為陰影
            offset: const Offset(4, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 標題
          Center(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(thickness: 2), // 分隔線
          const SizedBox(height: 5),
          // 條列式項目
          ...items.map((item) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(
              item,
              style: const TextStyle(fontSize: 18),
            ),
          )),
        ],
      ),
    );
  }
}
class Screen4 extends StatelessWidget {
  const Screen4({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 20),
          // 標題區
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "未來專業方向",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
          ),

          // 職涯方向 1：網路與資安
          _buildCareerCard(
            context,
            icon: Icons.security,
            title: "網路與資安工程師",
            color: Colors.blue.shade100,
            description: "結合我在「計算機網路」的基礎與 Cisco 設備設定的興趣，並應用修習過的「網路安全」、「高速網路」 等課程知識。未來可投入企業網路架構規劃、防火牆建置與資訊安全防護工作。",
          ),

          // 職涯方向 2：軟體後端開發
          _buildCareerCard(
            context,
            icon: Icons.terminal,
            title: "軟體/後端工程師",
            color: Colors.green.shade100,
            description: "憑藉紮實的「資料結構」、「演算法」 與「資料庫」能力，加上我對資料壓縮技術（如 Huffman、Arithmetic coding）的鑽研。我希望能開發高效率、低延遲的系統後端，優化資料傳輸與儲存效能。",
          ),

          // 職涯方向 3：AI 與數據分析
          _buildCareerCard(
            context,
            icon: Icons.psychology,
            title: "AI 與數據工程師",
            color: Colors.orange.shade100,
            description: "應用「人工智慧」、「深度學習理論與實作」 的所學，結合我對 Python 與強化學習（Reinforcement Learning）的實作經驗。目標是利用數據驅動決策，開發智慧自動化系統或交易策略模型。",
          ),

          // 職涯方向 4：全端/行動開發
          _buildCareerCard(
            context,
            icon: Icons.phone_android,
            title: "App 與全端開發",
            color: Colors.purple.shade100,
            description: "整合「網際網路暨應用」 與「物件導向程式設計」 的觀念，利用 Flutter 或其他框架進行跨平台開發。將複雜的邏輯轉化為直覺的使用者介面，創造能解決實際問題的應用程式。",
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // 職涯卡片模組
  Widget _buildCareerCard(BuildContext context, {required IconData icon, required String title, required String description, required Color color}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.6),
            offset: const Offset(4, 4),
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 30, color: Colors.black87),
              ),
              const SizedBox(width: 15),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            description,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
              color: Colors.black87,
            ),
            textAlign: TextAlign.justify,
          ),
        ],
      ),
    );
  }
}
