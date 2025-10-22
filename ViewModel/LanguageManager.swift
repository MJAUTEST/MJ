//
//  LanguageManager.swift
//  mjtest
//
//  Created by apple on 27/4/2025.
//

import Foundation
import SwiftUI

class LanguageManager: ObservableObject {
    @Published var currentLanguage: Language = .english
    
    init() {
        loadSavedLanguage()
    }
    
    private func loadSavedLanguage() {
        if let savedLanguage = UserDefaults.standard.string(forKey: "selectedLanguage"),
           let language = Language(rawValue: savedLanguage) {
            currentLanguage = language
        }
    }
    
    enum Language: String, CaseIterable {
        case english = "en"
        case simplifiedChinese = "zh-Hans"
        
        var displayName: String {
            switch self {
            case .english: return "English"
            case .simplifiedChinese: return "简体中文"
            }
        }
        
        var flag: String {
            switch self {
            case .english: return "🇺🇸"
            case .simplifiedChinese: return "🇨🇳"
            }
        }
    }
    
    func simplifiedString(_ key: String) -> String {
        switch currentLanguage {
        case .english:
            return SimplifiedText.english[key] ?? key
        case .simplifiedChinese:
            return SimplifiedText.simplifiedChinese[key] ?? key
        }
    }
    
    func changeLanguage(to language: Language) {
        currentLanguage = language
        UserDefaults.standard.set(language.rawValue, forKey: "selectedLanguage")
        // Force UI update
        objectWillChange.send()
    }
}

// Simplified text constants for different languages
struct SimplifiedText {
    static let english: [String: String] = [
        // Navigation
        "events_title": "Events",
        "account_title": "Account",
        "offers_title": "Offers",
        "home_title": "Home",
        
        // Event related
        "location_label": "Location",
        "venue_label": "Venue",
        "guaranteed_label": "Prize",
        "entry_fee_label": "Cost",
        "registration_time": "Sign up",
        "rebuy_label": "Rebuy",
        "addon_label": "Add-on",
        "bounty_label": "Bounty",
        "mahjong_type": "Game Type",
        
        // Account related
        "already_member": "Already a member?",
        "get_card_to_play_mahjong": "GET A CARD TO\nPLAY MAHJONG",
        "my_account": "My Account",
        "name": "NAME",
        "account_number": "ACCOUNT NUMBER",
        "personal_details": "Personal Details",
        "my_notifications": "My Notifications",
        "family_member": "Family Member",
        "blacklist": "Blacklist",
        "preferences": "Preferences",
        "select_destination": "Select Destination",
        "language": "Language",
        "marketing_communications": "Marketing Communications",
        "security": "Security",
        "change_password": "Change Password",
        "enable_biometric_login": "Enable Biometric Login",
        "safer_gambling": "Safer Gambling",
        "responsible_gambling": "Responsible Gambling",
        "self_exclusion": "Self-Exclusion",
        "problem_gambling_help": "Problem Gambling Help",
        "help": "Help",
        "our_socials": "Our Socials",
        "guest_feedback": "Guest Feedback",
        "contact_us": "Contact Us",
        "code_of_conduct": "Code of Conduct",
        "mahjong_rules": "Mahjong Rules",
        "privacy_policy": "Privacy Policy",
        "terms_and_conditions": "Terms and Conditions",
        "terms_of_use": "Terms of Use",
        "faq": "FAQ",
        "log_out": "Log Out",
        "about_star_club": "About Mah Jong Australia",
        "about_player_card": "About Player Card",
        
        // Language Settings
        "select_language": "Select Language",
        "language_features": "Language Features",
        "simplified_language_description": "Simplified language uses shorter, clearer words for better understanding.",
        "simplified_text": "Simplified Text",
        "simplified_feature_1": "• Shorter, clearer words",
        "simplified_feature_2": "• Easy to understand",
        "simplified_feature_3": "• Better for all users",
        "done": "Done",
        
        // Home related
        "todays_games": "Today's Games",
        "championships": "Championships",
        "venue_finals": "Venue Finals",
        "view_all": "View all",
        "total_games": "Total Games",
        "live_score": "Live Score",
        "hi": "Hi",
        
        // Tab Bar
        "home": "Home",
        "offers": "Offers",
        "play": "Play",
        "account": "Account",
        
        // Popup
        "access_my": "Access My",
        "digital_card": "Digital Card",
        "my_profile": "My Profile",
        "live_score_popup": "Live Score",
        "login_required": "Login Required",
        "please_login_to_access": "Please log in to access your features.",
        "log_in_button": "Log In",
        "log_in": "Log In",
        "join_now": "Join Now",
        
        // PlayView related
        "mahjong_results": "Mahjong Results",
        "first_half_results": "First Half Results",
        "second_half_results": "Second Half Results",
        "refresh": "Refresh",
        "round": "Round",
        "total": "Total",
        "loading_all_rounds": "Loading all rounds data...",
        "error": "Error",
        "retry": "Retry",
        "loading_session_data": "Loading session data...",
        "fetching_results": "Fetching results for all rounds",
        
        // EventView related
        "region": "REGION",
        "venue": "VENUE",
        "start": "START",
        "entry": "ENTRY",
        "details": "Details",
        "close": "Close",
        "entry_fee": "Entry",
        "start_time": "Start Time",
        "guarantee": "Guarantee",
        "rego_time": "Rego Time",
        "late_rego_time": "Late Rego Time",
        "poker_type": "Poker Type",
        
        // OfferView related
        "loading_offers": "Loading offers...",
        "no_active_offers": "No Active Offers",
        "check_back_later": "Check back later for new offers and promotions",
        "valid_until": "Valid until",
        
        // BarCodeView related
        "my_digital_card": "MY DIGITAL CARD",
        "hello": "Hello",
        "account_id": "ACCOUNT ID",
        "could_not_generate_barcode": "Could not generate barcode",
        "please_login_to_view": "Please log in to view your digital card.",
        "player_statistics": "PLAYER STATISTICS",
        "current_rank": "CURRENT RANK",
        "games_played": "GAMES PLAYED",
        "progress_to": "PROGRESS TO",
        "games_more": "games more",
        "silver": "SILVER",
        "gold": "GOLD",
        "platinum": "PLATINUM",
        
        // LoginView related
        "please_log_into_account": "Please log into your account using your Member ID or Email.",
        "username": "USERNAME",
        "enter_member_id_or_email": "Enter Member ID or Email",
        "remember_username": "Remember Username?",
        "password": "PASSWORD",
        "enter_password": "Enter Password",
        "forgot_password": "Forgot Password?",
        "if_you_do_not_have_account": "If you do not have an account, please ",
        "guests_must_be_aged": "Guests must be aged 18 years or over to enter the casino. Player Activity Statements are available on request from the Membership Desk, via The Star App or our website.",
        "help_is_close": "Help is close at hand. GambleAware",
        "gambleaware_url": "gambleaware.nsw.gov.au 1800 858 858 Gambling",
        "helpline": "Helpline gamblinghelpqld.org.au BET WITH YOUR HEAD NOT OVER IT",
        
        // RegistrationView related
        "create_account": "Create Account",
        "personal_information": "Personal Information",
        "full_name": "Full Name",
        "member_number": "Member Number",
        "birth_of_date": "Birth of Date",
        "credentials": "Credentials",
        "email": "Email",
        "confirm_password": "Confirm Password",
        "passwords_do_not_match": "Passwords do not match",
        "register": "Register",
        "error_title": "Error",
        "ok": "OK",
        "unknown_error": "Unknown error occurred",
        
        // PersonalInformationView related
        "contact_information": "Contact Information",
        "mobile": "MOBILE",
        "home_phone": "HOME PHONE",
        "residential_address": "RESIDENTIAL ADDRESS",
        "mailing_address": "MAILING ADDRESS",
        "same_as_residential": "Same as Residential Address",
        "star_properties_practise": "The Star properties practise the responsible service of alcohol. Guests must be aged 18 years or over to enter the casino.",
        "player_activity_statements": "Player Activity Statements",
        "are_available_on_request": "are available on request from the Guest Service Desk, via The Star App or our Website.",
        
        // BlackListView related
        "enter_user_number": "Enter user number",
        "no_users_in_blacklist": "No users in blacklist.",
        
        // ChangePasswordView related
        "current_password": "Current Password",
        "new_password": "New Password",
        "confirm_new_password": "Confirm New Password",
        "please_fill_all_fields": "Please fill all fields correctly.",
        "user_not_found": "User not found. Please log in again.",
        "reauthentication_failed": "Re-authentication failed:",
        "password_update_failed": "Password update failed:",
        "password_changed_successfully": "Password changed successfully.",
        
        // FamilyMemberView related
        "enter_account_number": "Enter account number",
        "no_family_members_added": "No family members added.",
        
        // IndividualScoreView related
        "table": "Table",
        "score_round": "Round",
        
        // NotificationView related
        "notifications": "Notifications",
        "notification_settings": "Notification Settings",
        "push_notifications": "Push Notifications",
        "receive_notifications_for_game_updates": "Receive notifications for game updates",
        "you_currently_have_no_notifications": "YOU CURRENTLY HAVE NO NOTIFICATIONS.\nYOU MAY BE MISSING OUT!",
        "to_ensure_you_dont_miss_out": "To ensure you don't miss out on the latest news or offers check that you have 'App Notifications' enabled under 'Marketing Communications' preferences in your 'Account'. Alternatively, the team at the Guest Service Desk can assist you.",
        "help_is_close_at_hand": "Help is close at hand.\nGambleAware",
        "gambleaware_info": "gambleaware.nsw.gov.au\n1800 858 858",
        "bet_with_your_head": "BET WITH YOUR HEAD,\nNOT OVER IT.\nGambling Helpline",
        "gambling_helpline_info": "1800 858 858\ngamblinghelponline.org.au",
        "delete_selected": "Delete Selected",
        "new_tournament_available": "New Tournament Available",
        "sydney_championships_message": "Sydney $50,000 Mahjong Championships is now open for registration. Qualifying period starts June 1st.",
        "game_reminder": "Game Reminder",
        "game_reminder_message": "Your scheduled game at St. George Leagues Club starts in 30 minutes. Please arrive early.",
        "ranking_update": "Ranking Update",
        "ranking_update_message": "Congratulations! You've moved up to Gold rank with 75 games played. Keep it up!",
        "special_offer": "Special Offer",
        "special_offer_message": "Get 20% off your next game entry fee. Valid until end of this month. Use code: SAVE20",
        "weekly_summary": "Weekly Summary",
        "weekly_summary_message": "This week you played 8 games with a total score of +450 points. Great performance!",
        
        // MyProfileView related
        "rank": "Rank",
        "total_times_played": "Total Times Played",
        "total_games_last_month": "Total Games Last Month",
        "total_games_this_month": "Total Games This Month",
        "total_hand_points": "Total Hand Points",
        "total_season_points": "Total Season Points",
        "tournaments": "Tournaments",
        "qualifying_period": "Qualifying Period:",
        "recent_game_history": "Recent Game History",
        "show_less": "Show Less",
        "expand": "Expand",
        "date": "Date",
        "rank_label": "Rank",
        
        // Common
        "loading": "Loading...",
        "no_events": "No events for this date",
        "try_different_date": "Try selecting a different date",
        "free": "Free"
    ]
    
    static let simplifiedChinese: [String: String] = [
        // Navigation
        "events_title": "活动",
        "account_title": "账户",
        "offers_title": "优惠",
        "home_title": "首页",
        
        // Event related
        "location_label": "地点",
        "venue_label": "场馆",
        "guaranteed_label": "奖金",
        "entry_fee_label": "费用",
        "registration_time": "报名",
        "rebuy_label": "重买",
        "addon_label": "加买",
        "bounty_label": "赏金",
        "mahjong_type": "游戏类型",
        
        // Account related
        "already_member": "已是会员？",
        "get_card_to_play_mahjong": "获取卡牌\n开始麻将",
        "my_account": "我的账户",
        "name": "姓名",
        "account_number": "账户号码",
        "personal_details": "个人详情",
        "my_notifications": "我的通知",
        "family_member": "家庭成员",
        "blacklist": "黑名单",
        "preferences": "偏好设置",
        "select_destination": "选择目的地",
        "language": "语言",
        "marketing_communications": "营销通讯",
        "security": "安全",
        "change_password": "修改密码",
        "enable_biometric_login": "启用生物识别登录",
        "safer_gambling": "安全博彩",
        "responsible_gambling": "负责任博彩",
        "self_exclusion": "自我排除",
        "problem_gambling_help": "问题博彩帮助",
        "help": "帮助",
        "our_socials": "我们的社交",
        "guest_feedback": "客人反馈",
        "contact_us": "联系我们",
        "code_of_conduct": "行为准则",
        "mahjong_rules": "麻将规则",
        "privacy_policy": "隐私政策",
        "terms_and_conditions": "条款和条件",
        "terms_of_use": "使用条款",
        "faq": "常见问题",
        "log_out": "退出登录",
        "about_star_club": "关于澳大利亚麻将协会",
        "about_player_card": "关于玩家卡",
        
        // Language Settings
        "select_language": "选择语言",
        "language_features": "语言功能",
        "simplified_language_description": "简化语言使用更短、更清晰的词汇，便于理解。",
        "simplified_text": "简化文本",
        "simplified_feature_1": "• 更短、更清晰的词汇",
        "simplified_feature_2": "• 易于理解",
        "simplified_feature_3": "• 对所有用户都更好",
        "done": "完成",
        
        // Home related
        "todays_games": "今日游戏",
        "championships": "锦标赛",
        "venue_finals": "场馆决赛",
        "view_all": "查看全部",
        "total_games": "总游戏",
        "live_score": "实时分数",
        "hi": "你好",
        
        // Tab Bar
        "home": "首页",
        "offers": "优惠",
        "play": "游戏",
        "account": "账户",
        
        // Popup
        "access_my": "访问我的",
        "digital_card": "数字卡",
        "my_profile": "我的档案",
        "live_score_popup": "实时分数",
        "login_required": "需要登录",
        "please_login_to_access": "请登录以访问您的功能。",
        
        // PlayView related
        "mahjong_results": "麻将结果",
        "first_half_results": "上半场结果",
        "second_half_results": "下半场结果",
        "refresh": "刷新",
        "round": "轮次",
        "total": "总计",
        "loading_all_rounds": "加载所有轮次数据...",
        "error": "错误",
        "retry": "重试",
        "loading_session_data": "加载会话数据...",
        "fetching_results": "获取所有轮次结果",
        
        // EventView related
        "region": "地区",
        "venue": "场馆",
        "start": "开始",
        "entry": "入场费",
        "details": "详情",
        "close": "关闭",
        "entry_fee": "入场费",
        "start_time": "开始时间",
        "guarantee": "保证金",
        "rego_time": "报名时间",
        "late_rego_time": "延迟报名时间",
        "poker_type": "扑克类型",
        
        // OfferView related
        "loading_offers": "加载优惠...",
        "no_active_offers": "无活跃优惠",
        "check_back_later": "请稍后查看新优惠和促销活动",
        "valid_until": "有效期至",
        
        // BarCodeView related
        "my_digital_card": "我的数字卡",
        "hello": "你好",
        "account_id": "账户ID",
        "could_not_generate_barcode": "无法生成条形码",
        "please_login_to_view": "请登录以查看您的数字卡。",
        "player_statistics": "玩家统计",
        "current_rank": "当前等级",
        "games_played": "已玩游戏",
        "progress_to": "进度至",
        "games_more": "更多游戏",
        "silver": "白银",
        "gold": "黄金",
        "platinum": "铂金",
        
        // LoginView related
        "log_in": "登录",
        "log_in_button": "登录",
        "join_now": "立即加入",
        "please_log_into_account": "请使用您的会员ID或邮箱登录您的账户。",
        "username": "用户名",
        "enter_member_id_or_email": "输入会员ID或邮箱",
        "remember_username": "记住用户名？",
        "password": "密码",
        "enter_password": "输入密码",
        "forgot_password": "忘记密码？",
        "if_you_do_not_have_account": "如果您没有账户，请",
        "guests_must_be_aged": "客人必须年满18岁才能进入赌场。玩家活动报表可根据要求从会员服务台、通过星牌应用程序或我们的网站获取。",
        "help_is_close": "帮助就在身边。GambleAware",
        "gambleaware_url": "gambleaware.nsw.gov.au 1800 858 858 赌博",
        "helpline": "帮助热线 gamblinghelpqld.org.au 理性投注",
        
        // RegistrationView related
        "create_account": "创建账户",
        "personal_information": "个人信息",
        "full_name": "全名",
        "member_number": "会员号码",
        "birth_of_date": "出生日期",
        "credentials": "凭据",
        "email": "邮箱",
        "confirm_password": "确认密码",
        "passwords_do_not_match": "密码不匹配",
        "register": "注册",
        "error_title": "错误",
        "ok": "确定",
        "unknown_error": "发生未知错误",
        
        // PersonalInformationView related
        "contact_information": "联系信息",
        "mobile": "手机",
        "home_phone": "家庭电话",
        "residential_address": "居住地址",
        "mailing_address": "邮寄地址",
        "same_as_residential": "与居住地址相同",
        "star_properties_practise": "星牌物业实行负责任的服务。客人必须年满18岁才能进入赌场。",
        "player_activity_statements": "玩家活动报表",
        "are_available_on_request": "可根据要求从客户服务台、通过星牌应用程序或我们的网站获取。",
        
        // BlackListView related
        "enter_user_number": "输入用户号码",
        "no_users_in_blacklist": "黑名单中无用户。",
        
        // ChangePasswordView related
        "current_password": "当前密码",
        "new_password": "新密码",
        "confirm_new_password": "确认新密码",
        "please_fill_all_fields": "请正确填写所有字段。",
        "user_not_found": "未找到用户。请重新登录。",
        "reauthentication_failed": "重新验证失败：",
        "password_update_failed": "密码更新失败：",
        "password_changed_successfully": "密码修改成功。",
        
        // FamilyMemberView related
        "enter_account_number": "输入账户号码",
        "no_family_members_added": "未添加家庭成员。",
        
        // IndividualScoreView related
        "table": "桌子",
        "score_round": "轮次",
        
        // NotificationView related
        "notifications": "通知",
        "notification_settings": "通知设置",
        "push_notifications": "推送通知",
        "receive_notifications_for_game_updates": "接收游戏更新通知",
        "you_currently_have_no_notifications": "您目前没有通知。\n您可能错过了！",
        "help_is_close_at_hand": "帮助就在身边。\nGambleAware",
        "gambleaware_info": "gambleaware.nsw.gov.au\n1800 858 858",
        "bet_with_your_head": "理性投注，\n不要过度。\n赌博帮助热线",
        "gambling_helpline_info": "1800 858 858\ngamblinghelponline.org.au",
        "delete_selected": "删除选中",
        "new_tournament_available": "新锦标赛开放",
        "sydney_championships_message": "悉尼$50,000麻将锦标赛现已开放报名。资格赛期间从6月1日开始。",
        "game_reminder": "游戏提醒",
        "game_reminder_message": "您在圣乔治联盟俱乐部的预定游戏将在30分钟后开始。请提前到达。",
        "ranking_update": "排名更新",
        "ranking_update_message": "恭喜！您已升至黄金等级，共玩了75场游戏。继续加油！",
        "special_offer": "特别优惠",
        "special_offer_message": "下次游戏入场费享受20%折扣。有效期至本月末。使用代码：SAVE20",
        "weekly_summary": "周总结",
        "weekly_summary_message": "本周您玩了8场游戏，总得分为+450分。表现很棒！",
        
        // MyProfileView related
        "rank": "排名",
        "total_times_played": "总游戏次数",
        "total_games_last_month": "上月总游戏",
        "total_games_this_month": "本月总游戏",
        "total_hand_points": "总手牌积分",
        "total_season_points": "总赛季积分",
        "tournaments": "锦标赛",
        "qualifying_period": "资格赛期间：",
        "recent_game_history": "最近游戏历史",
        "show_less": "显示更少",
        "expand": "展开",
        "date": "日期",
        "rank_label": "排名",
        
        // Common
        "loading": "加载中...",
        "no_events": "此日期无活动",
        "try_different_date": "请选择其他日期",
        "free": "免费"
    ]
    

} 
