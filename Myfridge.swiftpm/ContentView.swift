import SwiftUI
import Combine
import UserNotifications
import UIKit

// ==========================================
// 1. THEME & LANGUAGE
// ==========================================

struct ThemeManager {
    static func getColor(for theme: String) -> Color {
        switch theme {
        case "Pink": return .pink
        case "Orange": return .orange
        case "Purple": return .purple
        case "Green": return .green
        case "Black": return .primary
        default: return .blue
        }
    }
}

enum AppLanguage: String, CaseIterable, Identifiable {
    case en = "English"
    case th = "ไทย"
    case cn = "中文"
    case jp = "日本語"
    case kr = "한국어"
    case es = "Español"
    case fr = "Français"
    case de = "Deutsch"
    case ru = "Русский"
    case pt = "Português"
    case it = "Italiano"
    var id: String { self.rawValue }
}

@MainActor
class LocalizationManager {
    static let shared = LocalizationManager()
    
    let translations: [String: [AppLanguage: String]] = [
        "app_name": [
            .en: "My Fridge", .th: "ตู้เย็นของฉัน", .cn: "我的冰箱", .jp: "マイ冷蔵庫",
            .kr: "나의 냉장고", .es: "Mi Nevera", .fr: "Mon Frigo", .de: "Mein Kühlschrank",
            .ru: "Мой Холодильник", .pt: "Minha Geladeira", .it: "Il Mio Frigo"
        ],
        "tab_fridge": [
            .en: "Fridge", .th: "ตู้เย็น", .cn: "冰箱", .jp: "冷蔵庫",
            .kr: "냉장고", .es: "Nevera", .fr: "Frigo", .de: "Kühlschrank",
            .ru: "Холодильник", .pt: "Geladeira", .it: "Frigo"
        ],
        "tab_shop": [
            .en: "Shopping", .th: "ซื้อของ", .cn: "购物", .jp: "買い物",
            .kr: "쇼핑", .es: "Compras", .fr: "Achats", .de: "Einkaufen",
            .ru: "Покупки", .pt: "Compras", .it: "Spesa"
        ],
        "tab_stats": [
            .en: "Stats", .th: "สถิติ", .cn: "统计", .jp: "統計",
            .kr: "통계", .es: "Stats", .fr: "Stats", .de: "Statistik",
            .ru: "Стат.", .pt: "Estat.", .it: "Stat."
        ],
        "all": [
            .en: "All", .th: "ทั้งหมด", .cn: "全部", .jp: "すべて",
            .kr: "전체", .es: "Todo", .fr: "Tout", .de: "Alle",
            .ru: "Все", .pt: "Tudo", .it: "Tutti"
        ],
        "shop_title": [
            .en: "Shopping List", .th: "รายการซื้อของ", .cn: "购物清单", .jp: "買い物リスト",
            .kr: "쇼핑 리스트", .es: "Lista de Compras", .fr: "Liste de Courses", .de: "Einkaufsliste",
            .ru: "Список покупок", .pt: "Lista de Compras", .it: "Lista della Spesa"
        ],
        "add_shop_item": [
            .en: "Add item...", .th: "เพิ่มรายการ...", .cn: "添加项目...", .jp: "アイテムを追加...",
            .kr: "항목 추가...", .es: "Añadir artículo...", .fr: "Ajouter un article...", .de: "Artikel hinzufügen...",
            .ru: "Добавить...", .pt: "Adicionar item...", .it: "Aggiungi voce..."
        ],
        "shop_empty": [
            .en: "List is empty", .th: "รายการว่างเปล่า", .cn: "清单为空", .jp: "リストは空です",
            .kr: "목록이 비어 있습니다", .es: "La lista está vacía", .fr: "La liste est vide", .de: "Liste ist leer",
            .ru: "Список пуст", .pt: "A lista está vazia", .it: "La lista è vuota"
        ],
        "stats_title": [
            .en: "My Impact", .th: "ผลลัพธ์ของฉัน", .cn: "我的影响", .jp: "私の成果",
            .kr: "나의 영향", .es: "Mi Impacto", .fr: "Mon Impact", .de: "Mein Einfluss",
            .ru: "Мой вклад", .pt: "Meu Impacto", .it: "Il Mio Impatto"
        ],
        "saved_items": [
            .en: "Saved", .th: "กินทัน", .cn: "已保存", .jp: "救った",
            .kr: "절약됨", .es: "Salvado", .fr: "Sauvé", .de: "Gerettet",
            .ru: "Спасено", .pt: "Salvo", .it: "Salvato"
        ],
        "wasted_items": [
            .en: "Wasted", .th: "ทิ้งไป", .cn: "浪费", .jp: "廃棄",
            .kr: "낭비됨", .es: "Desperdiciado", .fr: "Gaspillé", .de: "Verschwendet",
            .ru: "Выброшено", .pt: "Desperdiçado", .it: "Sprecato"
        ],
        "money_saved": [
            .en: "Money Saved", .th: "ประหยัดเงินไป", .cn: "省下的钱", .jp: "節約金額",
            .kr: "절약한 돈", .es: "Dinero Ahorrado", .fr: "Argent Économisé", .de: "Gespartes Geld",
            .ru: "Сэкономлено", .pt: "Dinheiro Salvo", .it: "Soldi Risparmiati"
        ],
        "login_title": [
            .en: "Welcome", .th: "ยินดีต้อนรับ", .cn: "欢迎", .jp: "ようこそ",
            .kr: "환영합니다", .es: "Bienvenido", .fr: "Bienvenue", .de: "Willkommen",
            .ru: "Добро пожаловать", .pt: "Bem-vindo", .it: "Benvenuto"
        ],
        "login_button": [
            .en: "Log In", .th: "เข้าสู่ระบบ", .cn: "登录", .jp: "ログイン",
            .kr: "로그인", .es: "Iniciar sesión", .fr: "Connexion", .de: "Anmelden",
            .ru: "Войти", .pt: "Entrar", .it: "Accedi"
        ],
        "settings": [
            .en: "Settings", .th: "ตั้งค่า", .cn: "设置", .jp: "設定",
            .kr: "설정", .es: "Ajustes", .fr: "Réglages", .de: "Einstellungen",
            .ru: "Настройки", .pt: "Configurações", .it: "Impostazioni"
        ],
        "language": [
            .en: "Language", .th: "ภาษา", .cn: "语言", .jp: "言語",
            .kr: "언어", .es: "Idioma", .fr: "Langue", .de: "Sprache",
            .ru: "Язык", .pt: "Idioma", .it: "Lingua"
        ],
        "logout": [
            .en: "Log Out", .th: "ออกจากระบบ", .cn: "登出", .jp: "ログアウト",
            .kr: "로그아웃", .es: "Cerrar sesión", .fr: "Déconnexion", .de: "Abmelden",
            .ru: "Выйти", .pt: "Sair", .it: "Disconnetti"
        ],
        // Categories
        "Meat": [.en: "Meat", .th: "เนื้อสัตว์", .cn: "肉类", .jp: "肉類", .kr: "고기", .es: "Carne", .fr: "Viande", .de: "Fleisch", .ru: "Мясо", .pt: "Carne", .it: "Carne"],
        "Fruit/Veg": [.en: "Fruit/Veg", .th: "ผัก/ผลไม้", .cn: "果蔬", .jp: "青果", .kr: "과일/채소", .es: "Fruta/Veg", .fr: "Fruits/Lég", .de: "Obst/Gemüse", .ru: "Фрукты/Овощи", .pt: "Fruta/Leg", .it: "Frutta/Verdura"],
        "Drink": [.en: "Drink", .th: "เครื่องดื่ม", .cn: "饮料", .jp: "飲み物", .kr: "음료", .es: "Bebida", .fr: "Boisson", .de: "Getränk", .ru: "Напитки", .pt: "Bebida", .it: "Bevanda"],
        "Dairy": [.en: "Dairy", .th: "นม/เนย", .cn: "乳制品", .jp: "乳製品", .kr: "유제품", .es: "Lácteos", .fr: "Laitier", .de: "Milchprodukte", .ru: "Молочные", .pt: "Laticínios", .it: "Latticini"],
        "Snack": [.en: "Snack", .th: "ขนม", .cn: "零食", .jp: "スナック", .kr: "간식", .es: "Snack", .fr: "Goûter", .de: "Snack", .ru: "Закуски", .pt: "Lanche", .it: "Spuntino"],
        "Ingredient": [.en: "Ingredient", .th: "วัตถุดิบ", .cn: "配料", .jp: "食材", .kr: "재료", .es: "Ingrediente", .fr: "Ingrédient", .de: "Zutat", .ru: "Ингредиенты", .pt: "Ingrediente", .it: "Ingrediente"],
        "General": [.en: "General", .th: "ทั่วไป", .cn: "其他", .jp: "その他", .kr: "일반", .es: "General", .fr: "Général", .de: "Allgemein", .ru: "Общее", .pt: "Geral", .it: "Generale"],
        
        // Actions
        "eat": [.en: "Eat", .th: "กิน", .cn: "吃掉", .jp: "食べる", .kr: "먹기", .es: "Comer", .fr: "Manger", .de: "Essen", .ru: "Съесть", .pt: "Comer", .it: "Mangia"],
        "trash": [.en: "Trash", .th: "ทิ้ง", .cn: "丢弃", .jp: "捨てる", .kr: "버리기", .es: "Basura", .fr: "Jeter", .de: "Müll", .ru: "В мусор", .pt: "Lixo", .it: "Cestino"],
        "days_left": [.en: "days", .th: "วัน", .cn: "天", .jp: "日", .kr: "일", .es: "días", .fr: "jours", .de: "Tage", .ru: "дн.", .pt: "dias", .it: "giorni"],
        "expired": [.en: "Expired", .th: "หมดอายุ", .cn: "已过期", .jp: "期限切れ", .kr: "만료됨", .es: "Caducado", .fr: "Expiré", .de: "Abgelaufen", .ru: "Истек", .pt: "Vencido", .it: "Scaduto"],
        
        // Add Item Screen
        "add_item": [.en: "Add Item", .th: "เพิ่มของ", .cn: "添加物品", .jp: "追加", .kr: "추가", .es: "Añadir", .fr: "Ajouter", .de: "Hinzufügen", .ru: "Добавить", .pt: "Adicionar", .it: "Aggiungi"],
        "food_name_placeholder": [.en: "Food Name", .th: "ชื่ออาหาร", .cn: "食物名称", .jp: "食品名", .kr: "음식 이름", .es: "Nombre", .fr: "Nom", .de: "Name", .ru: "Название", .pt: "Nome", .it: "Nome"],
        "category": [.en: "Category", .th: "หมวดหมู่", .cn: "类别", .jp: "カテゴリー", .kr: "카테고리", .es: "Categoría", .fr: "Catégorie", .de: "Kategorie", .ru: "Категория", .pt: "Categoria", .it: "Categoria"],
        "expires_in": [.en: "Expires in", .th: "หมดอายุใน", .cn: "过期时间", .jp: "有効期限", .kr: "만료일", .es: "Caduca en", .fr: "Expire dans", .de: "Läuft ab in", .ru: "Истекает через", .pt: "Vence em", .it: "Scade tra"],
        "icon_select": [.en: "Icon/Photo", .th: "ไอคอน/รูปถ่าย", .cn: "图标/照片", .jp: "アイコン/写真", .kr: "아이콘/사진", .es: "Icono/Foto", .fr: "Icône/Photo", .de: "Icon/Foto", .ru: "Иконка/Фото", .pt: "Ícone/Foto", .it: "Icona/Foto"],
        "take_photo": [.en: "Photo", .th: "ถ่ายรูป", .cn: "拍照", .jp: "写真", .kr: "사진", .es: "Foto", .fr: "Photo", .de: "Foto", .ru: "Фото", .pt: "Foto", .it: "Foto"],
        "enter_name": [.en: "Enter Name", .th: "กรอกชื่อของคุณ", .cn: "输入名字", .jp: "名前を入力", .kr: "이름 입력", .es: "Ingresar nombre", .fr: "Entrez le nom", .de: "Namen eingeben", .ru: "Введите имя", .pt: "Digite o nome", .it: "Inserisci nome"],
        "display": [.en: "Display", .th: "การแสดงผล", .cn: "显示", .jp: "表示", .kr: "화면", .es: "Pantalla", .fr: "Affichage", .de: "Anzeige", .ru: "Экран", .pt: "Tela", .it: "Schermo"],
        "notifications": [.en: "Notifications", .th: "การแจ้งเตือน", .cn: "通知", .jp: "通知", .kr: "알림", .es: "Notificaciones", .fr: "Notifications", .de: "Benachrichtigungen", .ru: "Уведомления", .pt: "Notificações", .it: "Notifiche"],
        "daily_reminder": [.en: "Daily Reminder", .th: "เตือนประจำวัน", .cn: "每日提醒", .jp: "毎日のリマインダー", .kr: "일일 알림", .es: "Recordatorio diario", .fr: "Rappel quotidien", .de: "Tägliche Erinnerung", .ru: "Ежедневное напоминание", .pt: "Lembrete diário", .it: "Promemoria giornaliero"],
        "theme_color": [.en: "Theme Color", .th: "สีธีม", .cn: "主题颜色", .jp: "テーマ色", .kr: "테마 색상", .es: "Color del tema", .fr: "Couleur du thème", .de: "Themenfarbe", .ru: "Цвет темы", .pt: "Cor do tema", .it: "Colore tema"],
        
        // Ranks
        "rank_rookie": [.en: "Rookie", .th: "มือใหม่", .cn: "新手", .jp: "ルーキー", .kr: "루키", .es: "Novato", .fr: "Débutant", .de: "Anfänger", .ru: "Новичок", .pt: "Novato", .it: "Principiante"],
        "rank_pro": [.en: "Pro", .th: "โปร", .cn: "高手", .jp: "プロ", .kr: "프로", .es: "Pro", .fr: "Pro", .de: "Profi", .ru: "Профи", .pt: "Pro", .it: "Pro"],
        "rank_hero": [.en: "Hero", .th: "ฮีโร่", .cn: "英雄", .jp: "ヒーロー", .kr: "영웅", .es: "Héroe", .fr: "Héros", .de: "Held", .ru: "Герой", .pt: "Herói", .it: "Eroe"],
        "your_rank": [.en: "Your Rank", .th: "ฉายาของคุณ", .cn: "你的等级", .jp: "ランク", .kr: "나의 등급", .es: "Tu Rango", .fr: "Votre Rang", .de: "Dein Rang", .ru: "Ваш ранг", .pt: "Seu Rank", .it: "Il Tuo Grado"],

        // Mock Items
        "Salmon": [.en: "Salmon", .th: "แซลมอน", .cn: "三文鱼", .jp: "サーモン", .kr: "연어", .es: "Salmón", .fr: "Saumon", .de: "Lachs", .ru: "Лосось", .pt: "Salmão", .it: "Salmone"],
        "Beef Steak": [.en: "Beef Steak", .th: "สเต๊กเนื้อ", .cn: "牛排", .jp: "ビーフステーキ", .kr: "비프 스테이크", .es: "Filete de ternera", .fr: "Steak de bœuf", .de: "Rindersteak", .ru: "Стейк из говядины", .pt: "Bife de Carne", .it: "Bistecca di Manzo"],
        "Chicken": [.en: "Chicken", .th: "ไก่", .cn: "鸡肉", .jp: "鶏肉", .kr: "치킨", .es: "Pollo", .fr: "Poulet", .de: "Hähnchen", .ru: "Курица", .pt: "Frango", .it: "Pollo"],
        "Bacon": [.en: "Bacon", .th: "เบคอน", .cn: "培根", .jp: "ベーコン", .kr: "베이컨", .es: "Tocino", .fr: "Bacon", .de: "Speck", .ru: "Бекон", .pt: "Bacon", .it: "Pancetta"],
        "Avocado": [.en: "Avocado", .th: "อะโวคาโด", .cn: "牛油果", .jp: "アボカド", .kr: "아보카도", .es: "Aguacate", .fr: "Avocat", .de: "Avocado", .ru: "Авокадо", .pt: "Abacate", .it: "Avocado"],
        "Apple": [.en: "Apple", .th: "แอปเปิ้ล", .cn: "苹果", .jp: "リンゴ", .kr: "사과", .es: "Manzana", .fr: "Pomme", .de: "Apfel", .ru: "Яблоко", .pt: "Maçã", .it: "Mela"],
        "Banana": [.en: "Banana", .th: "กล้วย", .cn: "香蕉", .jp: "バナナ", .kr: "바나나", .es: "Plátano", .fr: "Banane", .de: "Banane", .ru: "Банан", .pt: "Banana", .it: "Banana"],
        "Carrot": [.en: "Carrot", .th: "แครอท", .cn: "胡萝卜", .jp: "ニンジン", .kr: "당근", .es: "Zanahoria", .fr: "Carotte", .de: "Karotte", .ru: "Морковь", .pt: "Cenoura", .it: "Carota"],
        "Broccoli": [.en: "Broccoli", .th: "บรอกโคลี", .cn: "西兰花", .jp: "ブロッコリー", .kr: "브로콜리", .es: "Brócoli", .fr: "Brocoli", .de: "Brokkoli", .ru: "Брокколи", .pt: "Brócolis", .it: "Broccoli"],
        "Tomato": [.en: "Tomato", .th: "มะเขือเทศ", .cn: "番茄", .jp: "トマト", .kr: "토마토", .es: "Tomate", .fr: "Tomate", .de: "Tomate", .ru: "Помидор", .pt: "Tomate", .it: "Pomodoro"],
        "Milk": [.en: "Milk", .th: "นม", .cn: "牛奶", .jp: "牛乳", .kr: "우유", .es: "Leche", .fr: "Lait", .de: "Milch", .ru: "Молоко", .pt: "Leite", .it: "Latte"],
        "Orange Juice": [.en: "Orange Juice", .th: "น้ำส้ม", .cn: "橙汁", .jp: "オレンジジュース", .kr: "오렌지 주스", .es: "Zumo de naranja", .fr: "Jus d'orange", .de: "Orangensaft", .ru: "Апельсиновый сок", .pt: "Suco de Laranja", .it: "Succo d'Arancia"],
        "Water": [.en: "Water", .th: "น้ำเปล่า", .cn: "水", .jp: "水", .kr: "물", .es: "Agua", .fr: "Eau", .de: "Wasser", .ru: "Вода", .pt: "Água", .it: "Acqua"],
        "Soda": [.en: "Soda", .th: "น้ำอัดลม", .cn: "苏打水", .jp: "ソーダ", .kr: "탄산음료", .es: "Refresco", .fr: "Soda", .de: "Limonade", .ru: "Газировка", .pt: "Refrigerante", .it: "Bibiita gassata"],
        "Cheese": [.en: "Cheese", .th: "ชีส", .cn: "奶酪", .jp: "チーズ", .kr: "치즈", .es: "Queso", .fr: "Fromage", .de: "Käse", .ru: "Сыр", .pt: "Queijo", .it: "Formaggio"],
        "Yogurt": [.en: "Yogurt", .th: "โยเกิร์ต", .cn: "酸奶", .jp: "ヨーグルト", .kr: "요거트", .es: "Yogur", .fr: "Yaourt", .de: "Joghurt", .ru: "Йогурт", .pt: "Iogurte", .it: "Yogurt"],
        "Butter": [.en: "Butter", .th: "เนย", .cn: "黄油", .jp: "バター", .kr: "버터", .es: "Mantequilla", .fr: "Beurre", .de: "Butter", .ru: "Масло", .pt: "Manteiga", .it: "Burro"],
        "Eggs": [.en: "Eggs", .th: "ไข่", .cn: "鸡蛋", .jp: "卵", .kr: "계란", .es: "Huevos", .fr: "Œufs", .de: "Eier", .ru: "Яйца", .pt: "Ovos", .it: "Uova"],
        "Rice": [.en: "Rice", .th: "ข้าว", .cn: "米饭", .jp: "ご飯", .kr: "쌀", .es: "Arroz", .fr: "Riz", .de: "Reis", .ru: "Рис", .pt: "Arroz", .it: "Riso"],
        "Bread": [.en: "Bread", .th: "ขนมปัง", .cn: "面包", .jp: "パン", .kr: "빵", .es: "Pan", .fr: "Pain", .de: "Brot", .ru: "Хлеб", .pt: "Pão", .it: "Pane"],
        "Orange Cake": [.en: "Orange Cake", .th: "เค้กส้ม", .cn: "橙子蛋糕", .jp: "オレンジケーキ", .kr: "오렌지 케이크", .es: "Pastel de naranja", .fr: "Gâteau à l'orange", .de: "Orangenkuchen", .ru: "Апельсиновый торт", .pt: "Bolo de Laranja", .it: "Torta all'Arancia"],
        "Chocolate": [.en: "Chocolate", .th: "ช็อกโกแลต", .cn: "巧克力", .jp: "チョコレート", .kr: "초콜릿", .es: "Chocolate", .fr: "Chocolat", .de: "Schokolade", .ru: "Шоколад", .pt: "Chocolate", .it: "Cioccolato"],
        "Cookie": [.en: "Cookie", .th: "คุกกี้", .cn: "饼干", .jp: "クッキー", .kr: "쿠키", .es: "Galleta", .fr: "Biscuit", .de: "Keks", .ru: "Печенье", .pt: "Biscoito", .it: "Biscotto"]
    ]
    func txt(_ key: String, lang: String) -> String {
        let selectedLang = AppLanguage(rawValue: lang) ?? .en
        return translations[key]?[selectedLang] ?? translations[key]?[.en] ?? key
    }
}

// ==========================================
// 2. CAMERA PICKER (Fixed for Simulator)
// ==========================================

struct CameraPicker: UIViewControllerRepresentable {
    @Binding var selectedImage: UIImage?
    @Environment(\.presentationMode) var presentationMode
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            picker.sourceType = .camera
        } else {
            print("⚠️ Camera not available, falling back to photo library")
            picker.sourceType = .photoLibrary
        }
        
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: CameraPicker
        init(_ parent: CameraPicker) {
            self.parent = parent
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.originalImage] as? UIImage {
                parent.selectedImage = image
            }
            parent.presentationMode.wrappedValue.dismiss()
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.presentationMode.wrappedValue.dismiss()
        }
    }
}

// ==========================================
// 3. DATA MODELS
// ==========================================

struct FoodItem: Identifiable, Equatable, Codable {
    let id: UUID
    var name: String
    var category: String
    var daysRemaining: Int
    var emoji: String
    let imageData: Data?
    var isConsumed: Bool
    
    init(id: UUID = UUID(), name: String, category: String, daysRemaining: Int, emoji: String, imageData: Data? = nil, isConsumed: Bool = false) {
        self.id = id
        self.name = name
        self.category = category
        self.daysRemaining = daysRemaining
        self.emoji = emoji
        self.imageData = imageData
        self.isConsumed = isConsumed
    }
}

struct ShoppingItem: Identifiable, Codable {
    let id: UUID
    var name: String
    var isChecked: Bool
    init(id: UUID = UUID(), name: String, isChecked: Bool = false) {
        self.id = id
        self.name = name
        self.isChecked = isChecked
    }
}

// ==========================================
// 4. VIEW MODEL & LOGIC
// ==========================================

@MainActor
class NotificationManager {
    static let shared = NotificationManager()
    func requestPermission() { UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { _, _ in } }
    func scheduleDailyReminder(at date: Date, isEnabled: Bool) {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
        guard isEnabled else { return }
        let content = UNMutableNotificationContent()
        content.title = "Time to check your fridge! 🧊"
        content.body = "Don't let food go to waste."
        content.sound = .default
        let components = Calendar.current.dateComponents([.hour, .minute], from: date)
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
        UNUserNotificationCenter.current().add(UNNotificationRequest(identifier: "dailyReminder", content: content, trigger: trigger))
    }
}

@MainActor
class FridgeViewModel: ObservableObject {
    @Published var items: [FoodItem] = []
    @Published var shoppingList: [ShoppingItem] = []
    @Published var suggestedItem: FoodItem?
    @Published var showSuggestionPopup: Bool = false
    
    @AppStorage("savedCount") var savedCount: Int = 0
    @AppStorage("wastedCount") var wastedCount: Int = 0
    
    private let saveKey = "SavedFoodItems"
    private let shopKey = "SavedShoppingList"
    
    init() { loadData() }
    
    func loadData() {
        if let data = UserDefaults.standard.data(forKey: saveKey), let decoded = try? JSONDecoder().decode([FoodItem].self, from: data) { items = decoded }
        if let data = UserDefaults.standard.data(forKey: shopKey), let decoded = try? JSONDecoder().decode([ShoppingItem].self, from: data) { shoppingList = decoded }
    }
    
    func saveData() {
        if let encoded = try? JSONEncoder().encode(items) { UserDefaults.standard.set(encoded, forKey: saveKey) }
        if let encoded = try? JSONEncoder().encode(shoppingList) { UserDefaults.standard.set(encoded, forKey: shopKey) }
    }
    
    func loadMockData() {
        items = [
            FoodItem(name: "Milk", category: "Drink", daysRemaining: -1, emoji: "🥛"),
            FoodItem(name: "Salmon", category: "Meat", daysRemaining: 1, emoji: "🐟"),
            FoodItem(name: "Bread", category: "General", daysRemaining: 2, emoji: "🍞"),
            FoodItem(name: "Yogurt", category: "Dairy", daysRemaining: -2, emoji: "🍦"),
            FoodItem(name: "Chicken", category: "Meat", daysRemaining: 3, emoji: "🍗"),
            FoodItem(name: "Broccoli", category: "Fruit/Veg", daysRemaining: 4, emoji: "🥦"),
            FoodItem(name: "Tomato", category: "Fruit/Veg", daysRemaining: 5, emoji: "🍅"),
            FoodItem(name: "Apple", category: "Fruit/Veg", daysRemaining: 6, emoji: "🍎"),
            FoodItem(name: "Eggs", category: "Ingredient", daysRemaining: 7, emoji: "🥚"),
            FoodItem(name: "Carrot", category: "Fruit/Veg", daysRemaining: 8, emoji: "🥕"),
            FoodItem(name: "Cheese", category: "Dairy", daysRemaining: 10, emoji: "🧀"),
            FoodItem(name: "Orange Juice", category: "Drink", daysRemaining: 12, emoji: "🧃"),
            FoodItem(name: "Bacon", category: "Meat", daysRemaining: 14, emoji: "🥓"),
            FoodItem(name: "Beef Steak", category: "Meat", daysRemaining: 15, emoji: "🥩"),
            FoodItem(name: "Ice Cream", category: "Dairy", daysRemaining: 20, emoji: "🍨"),
            FoodItem(name: "Cookie", category: "Snack", daysRemaining: 25, emoji: "🍪"),
            FoodItem(name: "Soda", category: "Drink", daysRemaining: 30, emoji: "🥤"),
            FoodItem(name: "Butter", category: "Dairy", daysRemaining: 60, emoji: "🧈"),
            FoodItem(name: "Rice", category: "Ingredient", daysRemaining: 90, emoji: "🍚"),
            FoodItem(name: "Chocolate", category: "Snack", daysRemaining: 180, emoji: "🍫"),
            FoodItem(name: "Water", category: "Drink", daysRemaining: 365, emoji: "💧"),
            FoodItem(name: "Avocado", category: "Fruit/Veg", daysRemaining: 3, emoji: "🥑"),
            FoodItem(name: "Orange Cake", category: "Snack", daysRemaining: 5, emoji: "🍰")
        ].sorted { $0.daysRemaining < $1.daysRemaining }
        saveData()
    }
    
    func addItem(name: String, category: String, days: Int, emoji: String, image: UIImage?) {
        let compressedData = image?.jpegData(compressionQuality: 0.3)
        let newItem = FoodItem(name: name, category: category, daysRemaining: days, emoji: emoji, imageData: compressedData)
        items.append(newItem)
        items.sort { $0.daysRemaining < $1.daysRemaining }
        saveData()
    }
    
    func updateItem(item: FoodItem) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index] = item
            items.sort { $0.daysRemaining < $1.daysRemaining }
            saveData()
        }
    }
    
    func removeItem(id: UUID, isConsumed: Bool) {
        if let index = items.firstIndex(where: { $0.id == id }) {
            showSuggestionPopup = false
            if isConsumed { savedCount += 1 } else { wastedCount += 1 }
            withAnimation(.spring()) { items[index].isConsumed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation { self.items.removeAll { $0.id == id }; self.saveData() }
            }
        }
    }
    
    func addShoppingItem(name: String) { shoppingList.append(ShoppingItem(name: name)); saveData() }
    func toggleShoppingItem(id: UUID) { if let index = shoppingList.firstIndex(where: { $0.id == id }) { shoppingList[index].isChecked.toggle(); saveData() } }
    func removeShoppingItem(at offsets: IndexSet) { shoppingList.remove(atOffsets: offsets); saveData() }
    
    func deleteShoppingItem(_ item: ShoppingItem) {
        shoppingList.removeAll { $0.id == item.id }
        saveData()
    }
    
    func pickRandomItem() { suggestedItem = items.filter { !$0.isConsumed && $0.daysRemaining >= 0 }.randomElement(); withAnimation(.spring()) { showSuggestionPopup = true } }
    var urgentCount: Int { items.filter { $0.daysRemaining <= 2 && $0.daysRemaining >= 0 }.count }
}

// ==========================================
// 5. MAIN VIEWS
// ==========================================

struct ContentView: View {
    @AppStorage("isLoggedIn") var isLoggedIn = false
    @AppStorage("hasSeenOnboarding") var hasSeenOnboarding = false
    @AppStorage("appearance") var appearance = "System"
    @StateObject var viewModel = FridgeViewModel()
    @State private var showAddSheet = false
    @AppStorage("language") var language = "English"
    
    var selectedColorScheme: ColorScheme? {
        switch appearance {
        case "Light": return .light; case "Dark": return .dark; default: return nil
        }
    }
    
    var body: some View {
        ZStack {
            if !isLoggedIn { LoginView().transition(.opacity) }
            else if !hasSeenOnboarding { OnboardingView(hasSeenOnboarding: $hasSeenOnboarding).transition(.opacity) }
            else {
                TabView {
                    MainAppView(viewModel: viewModel, showAddSheet: $showAddSheet).tabItem { Label(txt("tab_fridge"), systemImage: "snowflake") }
                    ShoppingListView(viewModel: viewModel).tabItem { Label(txt("tab_shop"), systemImage: "cart.fill") }
                    StatsView(viewModel: viewModel).tabItem { Label(txt("tab_stats"), systemImage: "chart.pie.fill") }
                }.transition(.move(edge: .trailing))
            }
        }
        .animation(.easeInOut, value: isLoggedIn)
        .animation(.easeInOut, value: hasSeenOnboarding)
        .preferredColorScheme(selectedColorScheme)
    }
    func txt(_ k: String) -> String { LocalizationManager.shared.txt(k, lang: language) }
}

struct LoginView: View {
    @AppStorage("username") var username = ""
    @AppStorage("isLoggedIn") var isLoggedIn = false
    @AppStorage("language") var language = "English"
    @AppStorage("appTheme") var appTheme = "Blue"
    @State private var inputName = ""
    @FocusState private var isFocused: Bool
    
    var body: some View {
        ZStack {
            ThemeManager.getColor(for: appTheme).opacity(0.1).ignoresSafeArea().onTapGesture { isFocused = false }
            VStack(spacing: 30) {
                Spacer()
                // ✅ แสดงโลโก้แอป (ต้องมีรูปชื่อ app_logo ใน Assets)
                Image("app_logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 300) // ✅ ขยายขนาดเป็น 2 เท่า (300x300)
                    .padding(.bottom, 20)

                Text(LocalizationManager.shared.txt("login_title", lang: language))
                    .font(.largeTitle).bold().multilineTextAlignment(.center)
                    .minimumScaleFactor(0.5).lineLimit(1)
                
                VStack(spacing: 15) {
                    TextField(LocalizationManager.shared.txt("enter_name", lang: language), text: $inputName)
                        .focused($isFocused).submitLabel(.done).padding()
                        .background(Color(UIColor.secondarySystemGroupedBackground)).cornerRadius(12).shadow(radius: 5).padding(.horizontal, 40)
                    Button(action: { if !inputName.isEmpty { username = inputName; withAnimation { isLoggedIn = true } } }) {
                        Text(LocalizationManager.shared.txt("login_button", lang: language)).font(.headline).foregroundColor(.white).frame(maxWidth: .infinity).padding().background(inputName.isEmpty ? Color.gray : ThemeManager.getColor(for: appTheme)).cornerRadius(12).shadow(radius: 5)
                    }.disabled(inputName.isEmpty).padding(.horizontal, 40)
                }
                Spacer()
                Picker("Language", selection: $language) { ForEach(AppLanguage.allCases) { lang in Text(lang.rawValue).tag(lang.rawValue) } }.pickerStyle(MenuPickerStyle()).padding(.bottom, 20)
            }
        }
    }
}

struct SettingsView: View {
    @Binding var isPresented: Bool
    @AppStorage("isLoggedIn") var isLoggedIn = true
    @AppStorage("notificationsEnabled") var notificationsEnabled = false
    @AppStorage("notificationTimeInterval") var notificationTimeInterval: Double = Date().timeIntervalSince1970
    @AppStorage("appTheme") var appTheme = "Blue"
    @AppStorage("appearance") var appearance = "System"
    @AppStorage("language") var language = "English"
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text(txt("display"))) {
                    Picker(txt("language"), selection: $language) { ForEach(AppLanguage.allCases) { lang in Text(lang.rawValue).tag(lang.rawValue) } }
                    Picker("Mode", selection: $appearance) { Text(txt("System")).tag("System"); Text(txt("Light")).tag("Light"); Text(txt("Dark")).tag("Dark") }.pickerStyle(SegmentedPickerStyle())
                }
                Section(header: Text(txt("notifications"))) {
                    Toggle(txt("daily_reminder"), isOn: $notificationsEnabled).onChange(of: notificationsEnabled) { if $0 { NotificationManager.shared.requestPermission() } }
                    if notificationsEnabled { DatePicker("Time", selection: Binding(get: { Date(timeIntervalSince1970: notificationTimeInterval) }, set: { notificationTimeInterval = $0.timeIntervalSince1970 }), displayedComponents: .hourAndMinute) }
                }
                Section(header: Text(txt("theme_color"))) {
                    Picker("Color", selection: $appTheme) { Text(txt("Blue")).tag("Blue"); Text(txt("Pink")).tag("Pink"); Text(txt("Orange")).tag("Orange"); Text(txt("Purple")).tag("Purple"); Text(txt("Green")).tag("Green"); Text(txt("Black")).tag("Black") }.pickerStyle(SegmentedPickerStyle())
                }
                Section { Button(action: { isLoggedIn = false; isPresented = false }) { Text(txt("logout")).foregroundColor(.red) } }
            }
            .navigationTitle(txt("settings")).navigationBarItems(trailing: Button(txt("close")) { isPresented = false })
        }
    }
    func txt(_ key: String) -> String { return LocalizationManager.shared.txt(key, lang: language) }
}

struct ShoppingListView: View {
    @ObservedObject var viewModel: FridgeViewModel
    @State private var newItemName = ""
    @AppStorage("language") var language = "English"
    @AppStorage("appTheme") var appTheme = "Blue"
    
    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    TextField(txt("add_shop_item"), text: $newItemName)
                        .padding(10)
                        .background(Color(UIColor.secondarySystemBackground))
                        .cornerRadius(10)
                        .submitLabel(.done)
                        .onSubmit {
                            addItem()
                        }
                    
                    Button(action: { addItem() }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 30))
                            .foregroundColor(ThemeManager.getColor(for: appTheme))
                            .opacity(newItemName.isEmpty ? 0.5 : 1.0)
                    }
                }
                .padding()
                
                if viewModel.shoppingList.isEmpty {
                    Spacer(); Text(txt("shop_empty")).foregroundColor(.gray); Spacer()
                } else {
                    List {
                        ForEach(viewModel.shoppingList) { item in
                            HStack {
                                Button(action: { viewModel.toggleShoppingItem(id: item.id) }) {
                                    Image(systemName: item.isChecked ? "checkmark.circle.fill" : "circle")
                                        .foregroundColor(item.isChecked ? .green : .gray)
                                        .font(.title2)
                                }
                                .buttonStyle(BorderlessButtonStyle())
                                
                                Text(item.name)
                                    .strikethrough(item.isChecked)
                                    .foregroundColor(item.isChecked ? .gray : .primary)
                                
                                Spacer()
                                
                                Button(action: {
                                    viewModel.deleteShoppingItem(item)
                                }) {
                                    Image(systemName: "trash")
                                        .foregroundColor(.red)
                                        .font(.body)
                                }
                                .buttonStyle(BorderlessButtonStyle())
                            }
                            .padding(.vertical, 4)
                        }
                        .onDelete(perform: viewModel.removeShoppingItem)
                    }
                    .listStyle(InsetGroupedListStyle())
                }
            }.navigationTitle(txt("shop_title"))
        }
    }
    
    func addItem() {
        if !newItemName.isEmpty {
            viewModel.addShoppingItem(name: newItemName)
            newItemName = ""
            UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
        } else {
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.error)
        }
    }
    
    func txt(_ k: String) -> String { LocalizationManager.shared.txt(k, lang: language) }
}

struct StatsView: View {
    @ObservedObject var viewModel: FridgeViewModel
    @AppStorage("language") var language = "English"
    @AppStorage("appTheme") var appTheme = "Blue"
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    VStack(spacing: 10) {
                        Text(txt("your_rank")).font(.headline).foregroundColor(.white)
                        let rank = getRank(saved: viewModel.savedCount)
                        Text(rank.emoji).font(.system(size: 60))
                        Text(rank.title).font(.largeTitle).bold().foregroundColor(.white).minimumScaleFactor(0.5).lineLimit(1)
                        Text("Saved: \(viewModel.savedCount)").font(.caption).foregroundColor(.white.opacity(0.8))
                    }
                    .padding(30).frame(maxWidth: .infinity).background(LinearGradient(gradient: Gradient(colors: [ThemeManager.getColor(for: appTheme), ThemeManager.getColor(for: appTheme).opacity(0.7)]), startPoint: .topLeading, endPoint: .bottomTrailing)).cornerRadius(20).shadow(radius: 5)
                    
                    HStack(spacing: 20) {
                        StatCard(title: txt("saved_items"), value: "\(viewModel.savedCount)", color: .green, icon: "checkmark.seal.fill")
                        StatCard(title: txt("wasted_items"), value: "\(viewModel.wastedCount)", color: .red, icon: "trash.fill")
                    }
                    let money = viewModel.savedCount * 50
                    VStack {
                        Text(txt("money_saved")).font(.headline).foregroundColor(.secondary)
                        Text("฿ \(money)").font(.system(size: 40, weight: .bold)).foregroundColor(ThemeManager.getColor(for: appTheme))
                        Text(txt("baht")).font(.caption).foregroundColor(.gray)
                    }.padding().frame(maxWidth: .infinity).background(Color(UIColor.secondarySystemGroupedBackground)).cornerRadius(15)
                }.padding()
            }.navigationTitle(txt("stats_title"))
        }
    }
    func txt(_ k: String) -> String { LocalizationManager.shared.txt(k, lang: language) }
    func getRank(saved: Int) -> (title: String, emoji: String) {
        if saved >= 20 { return (txt("rank_hero"), "🦸‍♂️") }
        else if saved >= 6 { return (txt("rank_pro"), "😎") }
        else { return (txt("rank_rookie"), "🐣") }
    }
}

struct StatCard: View {
    let title: String, value: String, color: Color, icon: String
    var body: some View {
        VStack {
            Image(systemName: icon).font(.largeTitle).foregroundColor(color).padding(.bottom, 5)
            Text(value).font(.title).bold()
            Text(title).font(.caption).foregroundColor(.secondary).lineLimit(1).minimumScaleFactor(0.5)
        }.padding().frame(maxWidth: .infinity).background(Color(UIColor.secondarySystemGroupedBackground)).cornerRadius(15).shadow(radius: 2)
    }
}

struct EditItemView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var viewModel: FridgeViewModel
    var itemToEdit: FoodItem?
    
    @State private var name = ""
    @State private var category = "General"
    @State private var days = 3
    @State private var emoji = "📦"
    @State private var selectedImage: UIImage?
    @State private var showCamera = false
    @AppStorage("language") var language = "English"
    let categories = ["Meat", "Fruit/Veg", "Drink", "Dairy", "Snack", "Ingredient", "General"]
    let emojis = ["🥩","🥦","🥛","🧀","🥚","🍰","🥤","🍎","🌶️","🍞"]
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text(txt("food_details"))) { TextField(txt("food_name_placeholder"), text: $name) }
                Section(header: Text(txt("category"))) { Picker(txt("category"), selection: $category) { ForEach(categories, id: \.self) { cat in Text(txt(cat)).tag(cat) } } }
                Section(header: Text(txt("expires_in"))) {
                    HStack {
                        TextField("0", value: $days, format: .number)
                            .keyboardType(.numberPad)
                            .foregroundColor(days <= 2 ? .orange : .primary)
                            .font(.headline)
                        Text(txt("days_left"))
                        Stepper("", value: $days, in: -1...3650)
                            .labelsHidden()
                    }
                }
                Section(header: Text(txt("icon_select"))) {
                    HStack {
                        if let image = selectedImage {
                            Image(uiImage: image).resizable().scaledToFill().frame(width: 60, height: 60).clipShape(RoundedRectangle(cornerRadius: 10))
                            Button(action: { selectedImage = nil }) { Image(systemName: "xmark.circle.fill").foregroundColor(.red) }
                        } else {
                            TextField(txt("type_emoji"), text: $emoji)
                            Button(action: { showCamera = true }) { HStack { Image(systemName: "camera.fill"); Text(txt("take_photo")) }.padding(8).background(Color.blue.opacity(0.1)).cornerRadius(8) }
                        }
                    }
                    if selectedImage == nil { ScrollView(.horizontal, showsIndicators: false) { HStack { ForEach(emojis, id: \.self) { e in Button(action: { emoji = e }) { Text(e).font(.largeTitle).padding(5).background(emoji == e ? Color.blue.opacity(0.2) : Color.clear).cornerRadius(8) } } } } }
                }
            }
            .navigationTitle(itemToEdit == nil ? txt("add_item") : txt("edit"))
            .navigationBarItems(leading: Button(txt("cancel")) { presentationMode.wrappedValue.dismiss() }, trailing: Button(itemToEdit == nil ? txt("save") : txt("update")) {
                if let item = itemToEdit {
                    var updatedItem = item
                    updatedItem.name = name; updatedItem.category = category; updatedItem.daysRemaining = days; updatedItem.emoji = emoji
                    if let img = selectedImage { updatedItem = FoodItem(id: item.id, name: name, category: category, daysRemaining: days, emoji: emoji, imageData: img.jpegData(compressionQuality: 0.3)) }
                    viewModel.updateItem(item: updatedItem)
                } else {
                    viewModel.addItem(name: name, category: category, days: days, emoji: emoji, image: selectedImage)
                }
                presentationMode.wrappedValue.dismiss()
            }.disabled(name.isEmpty))
            .sheet(isPresented: $showCamera) { CameraPicker(selectedImage: $selectedImage) }
            .onAppear {
                if let item = itemToEdit {
                    name = item.name; category = item.category; days = item.daysRemaining; emoji = item.emoji
                    if let data = item.imageData { selectedImage = UIImage(data: data) }
                }
            }
        }
    }
    func txt(_ key: String) -> String { return LocalizationManager.shared.txt(key, lang: language) }
}

struct MainAppView: View {
    @ObservedObject var viewModel: FridgeViewModel
    @Binding var showAddSheet: Bool
    @State private var showSettings = false
    @State private var editingItem: FoodItem?
    @State private var selectedCategory = "All"
    @AppStorage("appTheme") var appTheme = "Blue"
    @AppStorage("username") var username = "User"
    @AppStorage("language") var language = "English"
    @Environment(\.colorScheme) var colorScheme
    
    let categories = ["All", "Meat", "Fruit/Veg", "Drink", "Dairy", "Snack", "Ingredient", "General"]
    
    var filteredItems: [FoodItem] {
        if selectedCategory == "All" { return viewModel.items }
        return viewModel.items.filter { $0.category == selectedCategory }
    }
    
    var body: some View {
        ZStack {
            Color(UIColor.systemGroupedBackground).ignoresSafeArea()
            VStack(spacing: 0) {
                DashboardHeader(username: username, urgentCount: viewModel.urgentCount, themeColor: ThemeManager.getColor(for: appTheme), onSettingsTap: { showSettings = true }).padding(.bottom, 10)
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(categories, id: \.self) { cat in
                            Button(action: { selectedCategory = cat }) {
                                Text(cat == "All" ? txt("all") : txt(cat))
                                    .padding(.horizontal, 16).padding(.vertical, 8)
                                    .lineLimit(1)
                                    .background(selectedCategory == cat ? ThemeManager.getColor(for: appTheme) : (colorScheme == .dark ? Color.gray.opacity(0.3) : Color.white))
                                    .foregroundColor(selectedCategory == cat ? (appTheme == "Black" || appTheme == "White" ? Color(UIColor.systemBackground) : .white) : .primary)
                                    .cornerRadius(20).shadow(radius: 1)
                            }
                        }
                    }.padding(.horizontal).padding(.bottom, 10)
                }
                if viewModel.items.isEmpty {
                    Spacer(); VStack(spacing: 10) { Text(txt("empty_fridge")).font(.title2).bold().foregroundColor(.gray); Button(action: { viewModel.loadMockData() }) { Text(txt("reset_data")).foregroundColor(.blue) } }; Spacer()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(filteredItems) { item in
                                if !item.isConsumed {
                                    FoodCard(item: item, onRemove: { consumed in viewModel.removeItem(id: item.id, isConsumed: consumed) }, onEdit: { editingItem = item })
                                        .transition(.scale)
                                }
                            }
                        }.padding(.horizontal).padding(.bottom, 120)
                    }
                }
            }
            VStack { Spacer(); HStack(spacing: 15) { Spacer(); FloatingButton(icon: "dice.fill", color: .orange, label: txt("random_pick")) { viewModel.pickRandomItem() }; FloatingButton(icon: "plus", color: ThemeManager.getColor(for: appTheme), size: 65, label: txt("add_item")) { showAddSheet = true } }.padding() }
            if viewModel.showSuggestionPopup {
                Color.black.opacity(0.4).ignoresSafeArea().onTapGesture { withAnimation { viewModel.showSuggestionPopup = false } }
                SuggestionPopup(item: viewModel.suggestedItem, themeColor: ThemeManager.getColor(for: appTheme), onConfirm: { if let item = viewModel.suggestedItem { viewModel.removeItem(id: item.id, isConsumed: true) } }, onClose: { withAnimation { viewModel.showSuggestionPopup = false } })
                    .frame(maxWidth: 400).zIndex(1).transition(.scale)
            }
        }
        .sheet(isPresented: $showAddSheet) { EditItemView(viewModel: viewModel, itemToEdit: nil) }
        .sheet(item: $editingItem) { item in EditItemView(viewModel: viewModel, itemToEdit: item) }
        .sheet(isPresented: $showSettings) { SettingsView(isPresented: $showSettings) }
    }
    func txt(_ key: String) -> String { return LocalizationManager.shared.txt(key, lang: language) }
}

struct FoodCard: View {
    let item: FoodItem
    var onRemove: (Bool) -> Void
    var onEdit: () -> Void
    @AppStorage("language") var language = "English"
    @Environment(\.openURL) var openURL
    
    var body: some View {
        HStack(spacing: 12) {
            if let data = item.imageData, let uiImage = UIImage(data: data) { Image(uiImage: uiImage).resizable().scaledToFill().frame(width: 50, height: 50).clipShape(Circle()) }
            else { Text(item.emoji).font(.title).frame(width: 50, height: 50).background(Color.gray.opacity(0.1)).clipShape(Circle()) }
            VStack(alignment: .leading, spacing: 4) {
                Text(txt(item.name)).font(.headline).foregroundColor(.primary).lineLimit(1).minimumScaleFactor(0.8)
                Text(txt(item.category)).font(.caption).foregroundColor(.secondary).lineLimit(1)
            }
            Spacer()
            Button(action: onEdit) { Image(systemName: "pencil.circle.fill").font(.title2).foregroundColor(.gray).padding(5) }
            Button(action: {
                let query = "recipe menu \(item.name)".addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
                if let url = URL(string: "https://www.youtube.com/results?search_query=\(query)") { openURL(url) }
            }) { Image(systemName: "book.fill").font(.title2).foregroundColor(.orange).padding(8) }
            
            VStack(alignment: .trailing) {
                if item.daysRemaining < 0 {
                    Text(txt("expired")).font(.caption).bold().foregroundColor(.red).fixedSize()
                    Button(action: { onRemove(false) }) {
                        HStack {
                            Image(systemName: "trash.fill")
                            Text(txt("trash")).fixedSize()
                        }
                        .font(.caption2).bold().padding(4).padding(.horizontal, 8).background(Color.red.opacity(0.1)).foregroundColor(.red).cornerRadius(8)
                    }
                } else {
                    Text("\(item.daysRemaining) \(txt("days_left"))").font(.caption).bold().foregroundColor(item.daysRemaining <= 2 ? .orange : .green).fixedSize()
                    Button(action: { onRemove(true) }) {
                        Text(txt("eat")).fixedSize()
                        .font(.caption2).bold().padding(4).padding(.horizontal, 8).background(Color.blue.opacity(0.1)).foregroundColor(.blue).cornerRadius(8)
                    }
                }
            }
            .layoutPriority(1)
        }.padding().background(Color(UIColor.secondarySystemGroupedBackground)).cornerRadius(20).shadow(color: .black.opacity(0.05), radius: 5)
    }
    func txt(_ key: String) -> String { return LocalizationManager.shared.txt(key, lang: language) }
}

// ==========================================
// 6. UI COMPONENTS
// ==========================================

struct OnboardingView: View {
    @Binding var hasSeenOnboarding: Bool
    @State private var page = 0
    @AppStorage("language") var language = "English"
    
    var body: some View {
        ZStack {
            Color(UIColor.systemBackground).ignoresSafeArea()
            VStack {
                TabView(selection: $page) {
                    OnboardingPage(img: "trash.slash.fill", t: txt("ob_title1"), d: txt("ob_desc1"), c: .red).tag(0)
                    OnboardingPage(img: "clock.badge.exclamationmark.fill", t: txt("ob_title2"), d: txt("ob_desc2"), c: .orange).tag(1)
                    OnboardingPage(img: "dice.fill", t: txt("ob_title3"), d: txt("ob_desc3"), c: .blue).tag(2)
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
                .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .always))
                
                HStack {
                    if page > 0 {
                        Button(action: { withAnimation { page -= 1 } }) {
                            Image(systemName: "arrow.left").font(.title2).foregroundColor(.gray).padding()
                        }
                    } else {
                        Spacer().frame(width: 50)
                    }
                    Spacer()
                    Button(action: {
                        withAnimation {
                            if page < 2 { page += 1 } else { hasSeenOnboarding = true }
                        }
                    }) {
                        HStack {
                            Text(page == 2 ? txt("start") : txt("next")).bold()
                            Image(systemName: page == 2 ? "checkmark" : "arrow.right")
                        }
                        .foregroundColor(.white)
                        .padding(.vertical, 12)
                        .padding(.horizontal, 25)
                        .background(Capsule().fill(page == 2 ? Color.green : Color.blue))
                    }
                }
                .padding(30)
                .padding(.bottom, 50)
            }
        }
    }
    func txt(_ k: String) -> String { LocalizationManager.shared.txt(k, lang: language) }
}

struct OnboardingPage: View {
    let img: String
    let t: String
    let d: String
    let c: Color
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: img).font(.system(size: 100)).foregroundColor(c)
            Text(t).font(.largeTitle).bold().multilineTextAlignment(.center)
            Text(d).multilineTextAlignment(.center).padding()
        }
    }
}

struct DashboardHeader: View {
    let username: String
    let urgentCount: Int
    let themeColor: Color
    var onSettingsTap: () -> Void
    @AppStorage("language") var language = "English"
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 30)
                .fill(LinearGradient(gradient: Gradient(colors: [themeColor, themeColor.opacity(0.7)]), startPoint: .topLeading, endPoint: .bottomTrailing))
                .clipShape(CustomCorner(corners: [.bottomLeft, .bottomRight], radius: 35))
                .shadow(radius: 5)
            HStack {
                VStack(alignment: .leading) {
                    Text("Hi, \(username) 👋").font(.headline).foregroundColor(.white.opacity(0.8))
                    Text(LocalizationManager.shared.txt("app_name", lang: language))
                        .font(.largeTitle).fontWeight(.heavy).foregroundColor(.white)
                        .minimumScaleFactor(0.5).lineLimit(1)
                    if urgentCount > 0 {
                        Text("⚠️ \(urgentCount) items expiring")
                            .font(.caption)
                            .padding(6)
                            .background(Color.white.opacity(0.2))
                            .cornerRadius(20)
                            .foregroundColor(.white)
                    } else {
                        Text("✅ All good").foregroundColor(.white.opacity(0.9))
                    }
                }
                Spacer()
                Button(action: onSettingsTap) {
                    Image(systemName: "gearshape.fill").font(.title2).foregroundColor(.white).padding(10).background(Color.white.opacity(0.2)).clipShape(Circle())
                }
            }
            .padding(.horizontal, 25)
            .padding(.top, 40)
        }
        .ignoresSafeArea()
        .frame(height: 180)
    }
}

struct SuggestionPopup: View {
    let item: FoodItem?
    let themeColor: Color
    var onConfirm: () -> Void
    var onClose: () -> Void
    @AppStorage("language") var language = "English"
    
    var body: some View {
        VStack(spacing: 20) {
            if let item = item {
                Text("✨ \(txt("recommended")) ✨").headline()
                if let data = item.imageData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage).resizable().scaledToFill().frame(width: 100, height: 100).clipShape(RoundedRectangle(cornerRadius: 15))
                } else {
                    Text(item.emoji).font(.system(size: 80))
                }
                VStack {
                    Text(txt(item.name)).title()
                    Text("\(txt("eat_before")) \(item.daysRemaining) \(txt("days_left"))").caption()
                }
                Button(action: onConfirm) {
                    Text(txt("okay_eat")).bold().foregroundColor(.white).frame(maxWidth: .infinity).padding().background(themeColor).cornerRadius(15)
                }
            }
            Button(txt("close"), action: onClose).foregroundColor(.gray)
        }
        .padding(30)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .cornerRadius(25)
        .shadow(radius: 20)
        .padding(40)
    }
    
    func txt(_ k: String) -> String { LocalizationManager.shared.txt(k, lang: language) }
}

struct FloatingButton: View {
    let icon: String
    let color: Color
    let size: CGFloat
    let label: String
    let action: () -> Void
    
    init(icon: String, color: Color, size: CGFloat = 60.0, label: String, action: @escaping () -> Void) {
        self.icon = icon
        self.color = color
        self.size = size
        self.label = label
        self.action = action
    }
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: size * 0.4, weight: .bold))
                .foregroundColor(.white)
                .frame(width: size, height: size)
                .background(Circle().fill(color).shadow(radius: 4))
        }
        .accessibilityLabel(label)
    }
}

struct CustomCorner: Shape {
    var corners: UIRectCorner
    var radius: CGFloat
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

extension Text {
    func headline() -> some View { self.font(.headline).foregroundColor(.secondary) }
    func title() -> some View { self.font(.largeTitle).fontWeight(.bold).foregroundColor(.primary) }
    func caption() -> some View { self.font(.caption).foregroundColor(.gray) }
}
