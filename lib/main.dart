import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

// 使用 final player 保持不變，並設定循環播放
final player = AudioPlayer()..setReleaseMode(ReleaseMode.loop);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 🎨 主題優化：使用更現代的藍色系主題
    return MaterialApp(
      title: '個人電子履歷',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // 設定主色為深藍色
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue.shade700, primary: Colors.blue.shade700),
        // 讓 AppBar 和其他元件使用這個主題色
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue.shade700,
          foregroundColor: Colors.white,
          elevation: 4, // 增加陰影
        ),
        useMaterial3: true,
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

  final tabs = [
    const Screen1(),
    const Screen2(),
    const Screen3(),
    const Screen4(),
  ];

  int previousIndex = 0;
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (currentIndex == 0) player.play(AssetSource("1.mp3"));

    return Scaffold(
      appBar: AppBar(
        title: const Text("我的電子履歷 (Autobiography App)"),
        centerTitle: true,
      ),
      body: tabs[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        //  使用深藍色作為背景
        backgroundColor: Colors.blue.shade700,
        selectedItemColor: Colors.amberAccent, // 選中的顏色更亮眼
        unselectedItemColor: Colors.white70,
        selectedFontSize: 14, // 降低字體大小以更簡潔
        unselectedFontSize: 12,
        iconSize: 28, // 統一 Icon 尺寸
        currentIndex: currentIndex,
        items: [
          // 建議：選中/未選中 Icon 圖片尺寸應該相同，避免跳動
          BottomNavigationBarItem(
            icon: currentIndex == 0 ? Image.asset('assets/a1.png', width: 28, height: 28) : Image.asset('assets/a11.png', width: 28, height: 28),
            label: "自我介紹",
          ),
          BottomNavigationBarItem(
            icon: currentIndex == 1 ? Image.asset('assets/a2.png', width: 28, height: 28) : Image.asset('assets/a21.png', width: 28, height: 28),
            label: "學習歷程",
          ),
          BottomNavigationBarItem(
            icon: currentIndex == 2 ? Image.asset('assets/a3.jpg', width: 28, height: 28) : Image.asset('assets/a31.jpg', width: 28, height: 28),
            label: "學習計畫",
          ),
          BottomNavigationBarItem(
            icon: currentIndex == 3 ? Image.asset('assets/a4.png', width: 28, height: 28) : Image.asset('assets/a41.png', width: 28, height: 28),
            label: "專業方向",
          ),
        ],
        onTap: (index) {
          setState(() {
            previousIndex = currentIndex;
            currentIndex = index;
            // 播放音樂邏輯
            player.stop();
            player.play(AssetSource("${index + 1}.mp3"));
          });
        },
      ),
    );
  }
}

// =========================================================
// --- 通用 Helper Widgets 區塊 (供所有頁面共用) ---
// =========================================================

// 資訊列，用於 Screen1 & Screen2
Widget _buildInfoRow(String key, String value, {double keyWidth = 80}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: keyWidth, // 讓 Screen1 和 Screen2 可以設定不同寬度
          child: Text(
            "$key：",
            style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black54),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(color: Colors.black87),
          ),
        ),
      ],
    ),
  );
}

// 區塊標題，用於 Screen2 & Screen4
Widget _buildSectionHeader(String title, IconData icon, {Color color = Colors.blue}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10.0),
    child: Row(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    ),
  );
}

// 專案/實習卡片，用於 Screen2
Widget _buildProjectItem({required String title, required String duration, required String details, required Color color}) {
  return Card(
    margin: const EdgeInsets.only(bottom: 15.0),
    elevation: 4,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
      side: BorderSide(color: color, width: 2),
    ),
    child: Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "時程: $duration",
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 10),
          Text(
            details,
            style: const TextStyle(fontSize: 15, height: 1.4),
          ),
        ],
      ),
    ),
  );
}

// 時間軸標題，用於 Screen3
Widget _buildTimelineHeader(String title, Color color) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10.0),
    child: Row(
      children: [
        CircleAvatar(
          backgroundColor: color,
          radius: 5,
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const Expanded(child: Divider(indent: 10, color: Colors.black26)),
      ],
    ),
  );
}

// 時間軸單項內容，用於 Screen3
Widget _buildTimelineItem(String title, String subtitle) {
  return Padding(
    padding: const EdgeInsets.only(left: 15.0, top: 5.0, bottom: 8.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "• $title",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Text(
            subtitle,
            style: const TextStyle(fontSize: 15, color: Colors.black54),
          ),
        ),
      ],
    ),
  );
}

// =========================================================
// SCREEN 1: 自我介紹
// =========================================================

class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  final String s1 = "我出生在一個單純而溫暖的家庭，父母以民主開放的方式陪伴我成長，。在這樣的環境中，我學會了自律、負責，也培養出主動學習的習慣。求學期間，我不一定是最聰明的學生，但我一直努力尋找屬於自己的節奏，並在不同階段逐漸找到興趣與方向。升上大學後，我接觸到程式設計、人工智慧與資料處理等課程，開始對技術應用產生濃厚興趣。透過課堂專題與自我練習，我逐漸提升在程式開發、問題分析與系統整合方面的能力。大四期間，我投入兩項規模較大的專題，一個是基因演算法的個人化健身訓練系統，另一個是整合 Whisper Live 的擬真人語音面試平台。這些經驗讓我更清楚自己喜歡「把複雜的問題拆解成可以執行的邏輯」，也喜歡「從零打造一個真正能運作的系統」。在過程中，我學到了查資料、除錯、版本控制、協作溝通等實務技巧，也逐漸養成面對問題不退縮、願意持續嘗試的態度。 除了課業，我也重視跨領域能力的培養，像是英文能力、研究閱讀習慣及與他人的合作溝通。在大四銜接研究所期間，我開始閱讀論文、預習研究所課程，也主動參與專案開發，希望讓自己的基礎更加扎實。對我來說，成長不是一蹴可幾，而是一次次累積而來的結果。我相信自己不只是追求成績，更在意「能不能真正理解、真正做出成果」。未來，我希望能在研究所繼續深化人工智慧、語音互動與資料處理相關領域，並在實務中驗證自己的想法，期待能用所學為現實生活帶來價值。";

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch, // 讓元件水平拉伸
        children: [
          // 標題區塊
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person, size: 36, color: Colors.blueGrey),
              SizedBox(width: 8),
              Text(
                "Who Am I / 自我介紹",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Divider(color: Colors.blueGrey, thickness: 2), // 分隔線
          const SizedBox(height: 15),

          // 基本資料卡片 (使用頂級 _buildInfoRow)
          _buildBasicInfoCard(),
          const SizedBox(height: 20),

          // 自傳部分
          Card(
            elevation: 8, // 更大的陰影
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                s1,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.6,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.justify,
              ),
            ),
          ),
          const SizedBox(height: 30)
        ],
      ),
    );
  }

  // 獨立的 Widget 來建構基本資料卡片
  Widget _buildBasicInfoCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.blue.shade50, // 略微不同的背景色，與自傳卡片區分
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "基本資料 (Basic Information)",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey),
            ),
            const Divider(),
            _buildInfoRow("姓 名", "林郁蕙"),
            _buildInfoRow("就讀科系", "國立高雄科技大學 資訊工程系"),
            _buildInfoRow("出生日期", "93/07/19"),
            _buildInfoRow("性 別", "F"),
            _buildInfoRow("電 話", "0911XXX779"),
            _buildInfoRow("電子郵件", "xiao99178@gmail.com"),
          ],
        ),
      ),
    );
  }
}

// =========================================================
// SCREEN 2: 學習歷程
// =========================================================

class Screen2 extends StatelessWidget {
  const Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 標題區塊
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.school, size: 36, color: Colors.indigo),
              SizedBox(width: 8),
              Text(
                "學習歷程與核心能力",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Divider(color: Colors.indigo, thickness: 2),

          // 1. 學術背景卡片
          _buildSectionHeader("學術背景 (Education)", Icons.bar_chart, color: Colors.indigo),
          _buildEducationCard(context),
          const SizedBox(height: 30),

          // 2. 專業技能與外語能力
          _buildSectionHeader("核心能力 (Skills)", Icons.code, color: Colors.indigo),
          _buildSkillsTable(context),
          const SizedBox(height: 30),

          // 3. 實戰經驗 (專題與實習)
          _buildSectionHeader("實戰經驗 (Projects & Internships)", Icons.engineering, color: Colors.indigo),
          _buildProjectList(context),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // --- Screen 2 Helper Widgets (使用頂級 Helper 構建) ---

  Widget _buildEducationCard(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "國立高雄科技大學 資訊工程系",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const Divider(),
            _buildInfoRow("總 GPA", "3.61 / 4.3", keyWidth: 100),
            _buildInfoRow("系排名趨勢", "大三成績顯著進步，系排提升至 15% (三下)", keyWidth: 100),
            _buildInfoRow("預修課程", "資料探勘 (91), 基因演算法 (90)", keyWidth: 100),
            _buildInfoRow("專業優良課程", "演算法 (97), 資訊理論 (94)", keyWidth: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillsTable(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(1),
          1: FlexColumnWidth(2.5),
        },
        border: TableBorder.all(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10)),
        children: [
          _buildTableRow(['類別', '項目'], isHeader: true),
          _buildTableRow(['程式語言', 'Java, Python, HTML, CSS (熟悉 AI/ML 應用與系統整合)']),
          _buildTableRow(['外語能力', 'TOEIC 580 / PELC B1 (已參加加強班，目標 750+)']),
        ],
      ),
    );
  }

  TableRow _buildTableRow(List<String> data, {bool isHeader = false}) {
    return TableRow(
      decoration: BoxDecoration(
        color: isHeader ? Colors.blue.shade50 : Colors.white,
      ),
      children: data.map((item) {
        return Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
            item,
            style: TextStyle(
              fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
              fontSize: 15,
              color: isHeader ? Colors.blue.shade700 : Colors.black87,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildProjectList(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildProjectItem(
          title: "基於基因演算法之個人化健身訓練菜單最佳化技術 (TANET 2025 接受刊登)",
          duration: "2025.02 – 2025.06",
          details: "設計 GA-PFTMO 系統，透過演化式計算解決健身課表個人化問題。負責演算法設計、系統實作與結果驗證，成果已獲 TANET 2025 接受發表。",
          color: Colors.red.shade400,
        ),
        _buildProjectItem(
          title: "Footprint AI 信誠金融科技實習：擬真人語音專案 (Whisper Live)",
          duration: "2025.06 – 2025.08",
          details: "參與開發即時語音互動系統。負責 Whisper Live 架構導入、STT 模組評估與選擇，並優化推理引擎以實現即時字幕，深化對 AI 應用落地的理解。",
          color: Colors.orange.shade400,
        ),
        _buildProjectItem(
          title: "基於 Style-Bert-VITS2 模型之情感語音聊天機器人",
          duration: "2025.02 – 2025.06",
          details: "建置情感語音合成系統。負責模型選擇、語音資料前處理與測試，結合 ChatGPT 判斷情緒並生成具指定情感的語音回覆。",
          color: Colors.green.shade400,
        ),
      ],
    );
  }
}

// =========================================================
// SCREEN 3: 學習計畫
// =========================================================

class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lightbulb_outline, size: 32, color: Colors.amber),
              SizedBox(width: 8),
              Text(
                "未來學習與研究計畫",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Divider(color: Colors.amber, thickness: 2),

          // 下面這塊使用 Expanded 和 ListView
          Expanded(
            child: ListView(
              children: [
                // 第一段
                _buildTimelineHeader("大四銜接碩士期間", Colors.blue),
                _buildTimelineItem("精進英文能力", "目標多益 750分以上，善用學校資源，已參加加強班"),
                _buildTimelineItem("預習研究所課程", "銜接大學已修習的研究所課程，強化理論基礎"),
                _buildTimelineItem("閱讀相關論文", "培養論文閱讀與分析能力，以掌握近年研究重點與發展趨勢"),
                _buildTimelineItem("參加實習計畫", "累積專案經驗與實務能力"),

                const SizedBox(height: 20),

                // 第二段
                _buildTimelineHeader("碩士在學期間 (兩年)", Colors.green),
                _buildTimelineItem("系統學習專業課程", "強化人工智慧與資料處理理論與應用能力"),
                _buildTimelineItem("參與實驗室計畫", "加入指導教授之研究計畫，培養獨立思考與解決問題能力"),
                _buildTimelineItem("完成畢業論文", "結合理論與實務驗證成果，培養研究分析與創新能力"),
                _buildTimelineItem("參與學術交流", "參與學術研討會或工作坊，吸收新知並與同領域研究者交流"),

                const SizedBox(height: 20),

                // 第三段
                _buildTimelineHeader("碩士畢業後", Colors.purple),
                _buildTimelineItem("美國打工度假計畫", "提升英語溝通能力，體驗多元文化，拓展國際視野"),
                _buildTimelineItem("學以致用", "進入職場後，將研究知識應用於工作中，創造實際價值"),
                _buildTimelineItem("持續學習新技術", "關注科技發展趨勢，提升自我能力，保持競爭力"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =========================================================
// SCREEN 4: 專業方向
// =========================================================
class Screen4 extends StatelessWidget {
  const Screen4({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 標題區塊
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.precision_manufacturing, size: 36, color: Colors.teal),
              SizedBox(width: 8),
              Text(
                "專業研究方向與技術聚焦",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Divider(color: Colors.teal, thickness: 2),

          // 研究計畫總覽
          _buildSectionHeader("核心研究主題", Icons.search, color: Colors.teal),
          _buildResearchCard(
            title: "基於基因演算法之個人化新聞推薦模型研究",
            subtitle: "應用演化式計算於使用者行為特徵的動態權重優化",
            color: Colors.teal.shade700,
          ),
          const SizedBox(height: 20),

          // 研究目的與挑戰
          _buildSectionHeader("研究目的與創新點", Icons.lightbulb, color: Colors.teal),
          _buildObjectiveList([
            "解決傳統推薦系統因固定權重或純內容式推薦導致的個人化不足問題。",
            "建構多維度使用者行為特徵集合，包含停留時間 (Dwell Time) 與閱讀時段偏好等。",
            "運用基因演算法 (GA)設計自動化權重優化機制，實現模型的自適應與動態調整能力。",
            "提升推薦的準確度 (Precision@K)、召回率 (Recall@K) 與多樣性 (Diversity)。",
          ]),
          const SizedBox(height: 20),

          // 核心研究方法
          // 修正：Icons.settings_gear -> Icons.settings
          _buildSectionHeader("核心技術與方法 (Methodology)", Icons.settings, color: Colors.teal),
          _buildMethodologyCard(context),
          const SizedBox(height: 20),

          // 預期成果
          _buildSectionHeader("預期成果", Icons.verified, color: Colors.teal),
          _buildObjectiveList([
            "建立可量化的使用者行為特徵模型，能精確分析並解釋行為特徵對推薦的影響。",
            "獲得經實驗驗證的最佳行為特徵權重組合，形成 GA 優化行為權重矩陣模型。",
            "實驗證實 GA 動態調權模型在準確率與多樣性等指標上顯著優於傳統模型。",
          ], color: Colors.teal.shade700),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // --- Screen 4 Helper Widgets (使用頂級 Helper 構建) ---

  Widget _buildResearchCard({required String title, required String subtitle, required Color color}) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      // 修正：withOpacity(0.1) -> withAlpha(25)
      color: color.withAlpha(25),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 15, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildObjectiveList(List<String> objectives, {Color color = Colors.black87}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: objectives.map((obj) => Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.check_circle, size: 18, color: Colors.teal.shade400),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                obj,
                style: TextStyle(fontSize: 15, height: 1.4, color: color),
              ),
            ),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildMethodologyCard(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildMethodologyItem("資料來源", "MIND Dataset (Microsoft News Dataset)"),
            _buildMethodologyItem("建模特徵", "多維行為特徵：類別偏好、平均閱讀時長 (f₂)、點擊頻率 (f₃)、時段偏好、互動傾向"),
            _buildMethodologyItem("實驗驗證", "與基礎內容式推薦 (A) 及固定權重行為導向推薦 (B) 進行對比實驗"),
          ],
        ),
      ),
    );
  }

  Widget _buildMethodologyItem(String key, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            key,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.teal.shade700),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10.0, top: 2.0),
            child: Text(
              value,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}