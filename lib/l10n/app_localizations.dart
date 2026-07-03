import 'package:flutter/material.dart';
import '../services/username_validator.dart';
import 'app_locale.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('ro'),
    Locale('zh'),
    Locale('ru'),
    Locale('ko'),
    Locale('ja'),
    Locale('it'),
    Locale('fr'),
    Locale('es'),
    Locale('de'),
    Locale('nl'),
  ];

  String get(String key) =>
      _values[locale.languageCode]?[key] ?? _values[AppLocale.fallback]![key]!;

  String get appTitle => get('appTitle');
  String get subtitle => get('subtitle');
  String get sendOneEuro => get('sendOneEuro');
  String get purchaseFailed => get('purchaseFailed');
  String get addedToWallOfFame => get('addedToWallOfFame');
  String get billingUnavailable => get('billingUnavailable');
  String get restorePurchases => get('restorePurchases');
  String get restoring => get('restoring');
  String get wishlistTitle => get('wishlistTitle');
  String get wishlistSchool => get('wishlistSchool');
  String get wishlistHouse => get('wishlistHouse');
  String get wishlistCar => get('wishlistCar');
  String get wishlistGame => get('wishlistGame');
  String get wallOfFameCtaTitle => get('wallOfFameCtaTitle');
  String get wallOfFameCtaSubtitle => get('wallOfFameCtaSubtitle');
  String get alreadyOnWallOfFame => get('alreadyOnWallOfFame');
  String get nameHint => get('nameHint');
  String get claimYourSpot => get('claimYourSpot');
  String get seeWallOfFame => get('seeWallOfFame');
  String get nameTaken => get('nameTaken');
  String get wallOfFameTitle => get('wallOfFameTitle');
  String get wallOfFameLoadError => get('wallOfFameLoadError');
  String get retry => get('retry');
  String get wallOfFameEmpty => get('wallOfFameEmpty');
  String get thankYouHeading => get('thankYouHeading');
  String get thankYouCta => get('thankYouCta');

  String errorMessage(UsernameError error) {
    switch (error) {
      case UsernameError.required:
        return get('nameRequired');
      case UsernameError.tooShort:
        return get('nameTooShort');
      case UsernameError.tooLong:
        return get('nameTooLong');
      case UsernameError.invalidChars:
        return get('nameInvalidChars');
      case UsernameError.profanity:
        return get('nameNotAllowed');
    }
  }

  static const Map<String, Map<String, String>> _values = {
    'en': {
      'appTitle': 'Please, give me 1 euro',
      'subtitle':
          "You'll get a motivational, emotional, funny thank you letter.",
      'sendOneEuro': 'Send 1 euro',
      'purchaseFailed': 'Purchase failed.',
      'addedToWallOfFame': "You're on the Wall of Fame!",
      'billingUnavailable': 'Billing is unavailable right now.',
      'restorePurchases': 'Restore purchases',
      'restoring': 'Restoring...',
      'wishlistTitle': 'My little wishlist ✨',
      'wishlistSchool': 'Keep my kids to a good school',
      'wishlistHouse': 'Own a small house',
      'wishlistCar': 'Buy an EV car',
      'wishlistGame': 'GTA VI',
      'wallOfFameCtaTitle': 'Do you want your name on the Wall of Fame?',
      'wallOfFameCtaSubtitle': 'A lifetime spot, forever.',
      'alreadyOnWallOfFame': "You're already on the Wall of Fame!",
      'nameHint': 'Your name',
      'claimYourSpot': 'Claim your spot',
      'seeWallOfFame': 'See the Wall of Fame',
      'nameRequired': 'Please enter a name.',
      'nameTooShort': 'Name must be at least 3 characters.',
      'nameTooLong': 'Name must be 20 characters or fewer.',
      'nameInvalidChars': 'Only letters, numbers, spaces, _ and - are allowed.',
      'nameNotAllowed': "That name isn't allowed. Please choose another.",
      'nameTaken': 'That name is already taken.',
      'wallOfFameTitle': 'Wall of Fame',
      'wallOfFameLoadError': 'Could not load the Wall of Fame.',
      'retry': 'Retry',
      'wallOfFameEmpty': 'No names yet. Be the first!',
      'thankYouHeading': 'Thank you!',
      'thankYouCta': 'That means a lot!',
    },
    'ro': {
      'appTitle': 'Te rog, dă-mi 1 euro',
      'subtitle':
          'Vei primi o scrisoare de mulțumire motivațională, emoționantă și amuzantă.',
      'sendOneEuro': 'Trimite 1 euro',
      'purchaseFailed': 'Plata a eșuat.',
      'addedToWallOfFame': 'Ești pe Zidul Faimei!',
      'billingUnavailable': 'Plățile nu sunt disponibile momentan.',
      'restorePurchases': 'Restaurează achizițiile',
      'restoring': 'Se restaurează...',
      'wishlistTitle': 'Lista mea de dorințe ✨',
      'wishlistSchool': 'Să-mi țin copiii la o școală bună',
      'wishlistHouse': 'Să am o casă mică',
      'wishlistCar': 'Să cumpăr o mașină electrică',
      'wishlistGame': 'GTA VI',
      'wallOfFameCtaTitle': 'Vrei numele tău pe Zidul Faimei?',
      'wallOfFameCtaSubtitle': 'Un loc pe viață, pentru totdeauna.',
      'alreadyOnWallOfFame': 'Ești deja pe Zidul Faimei!',
      'nameHint': 'Numele tău',
      'claimYourSpot': 'Revendică-ți locul',
      'seeWallOfFame': 'Vezi Zidul Faimei',
      'nameRequired': 'Te rugăm să introduci un nume.',
      'nameTooShort': 'Numele trebuie să aibă cel puțin 3 caractere.',
      'nameTooLong': 'Numele trebuie să aibă cel mult 20 de caractere.',
      'nameInvalidChars': 'Sunt permise doar litere, cifre, spații, _ și -.',
      'nameNotAllowed': 'Acest nume nu este permis. Alege altul, te rog.',
      'nameTaken': 'Acest nume este deja folosit.',
      'wallOfFameTitle': 'Zidul Faimei',
      'wallOfFameLoadError': 'Nu am putut încărca Zidul Faimei.',
      'retry': 'Reîncearcă',
      'wallOfFameEmpty': 'Niciun nume încă. Fii primul!',
      'thankYouHeading': 'Mulțumesc!',
      'thankYouCta': 'Asta înseamnă mult!',
    },
    'zh': {
      'appTitle': '请给我1欧元',
      'subtitle': '你将收到一封励志、感人又有趣的感谢信。',
      'sendOneEuro': '送1欧元',
      'purchaseFailed': '购买失败。',
      'addedToWallOfFame': '你已经上了荣誉墙！',
      'billingUnavailable': '支付功能暂时不可用。',
      'restorePurchases': '恢复购买',
      'restoring': '正在恢复…',
      'wishlistTitle': '我的小小愿望清单 ✨',
      'wishlistSchool': '让孩子上一所好学校',
      'wishlistHouse': '拥有一间小房子',
      'wishlistCar': '买一辆电动车',
      'wishlistGame': 'GTA VI',
      'wallOfFameCtaTitle': '想把你的名字放上荣誉墙吗？',
      'wallOfFameCtaSubtitle': '永久名额，一辈子有效。',
      'alreadyOnWallOfFame': '你已经在荣誉墙上了！',
      'nameHint': '你的名字',
      'claimYourSpot': '认领你的位置',
      'seeWallOfFame': '查看荣誉墙',
      'nameRequired': '请输入一个名字。',
      'nameTooShort': '名字至少需要3个字符。',
      'nameTooLong': '名字最多20个字符。',
      'nameInvalidChars': '只能使用字母、数字、空格、_ 和 -。',
      'nameNotAllowed': '这个名字不被允许，请换一个。',
      'nameTaken': '这个名字已经被使用了。',
      'wallOfFameTitle': '荣誉墙',
      'wallOfFameLoadError': '无法加载荣誉墙。',
      'retry': '重试',
      'wallOfFameEmpty': '还没有名字，快来当第一个吧！',
      'thankYouHeading': '谢谢你！',
      'thankYouCta': '这对我意义重大！',
    },
    'ru': {
      'appTitle': 'Пожалуйста, дай мне 1 евро',
      'subtitle':
          'Ты получишь мотивирующее, трогательное и смешное благодарственное письмо.',
      'sendOneEuro': 'Отправить 1 евро',
      'purchaseFailed': 'Платёж не удался.',
      'addedToWallOfFame': 'Ты теперь на Стене Славы!',
      'billingUnavailable': 'Платежи сейчас недоступны.',
      'restorePurchases': 'Восстановить покупки',
      'restoring': 'Восстановление...',
      'wishlistTitle': 'Мой маленький список желаний ✨',
      'wishlistSchool': 'Чтобы дети учились в хорошей школе',
      'wishlistHouse': 'Иметь свой небольшой дом',
      'wishlistCar': 'Купить электромобиль',
      'wishlistGame': 'GTA VI',
      'wallOfFameCtaTitle': 'Хочешь увидеть своё имя на Стене Славы?',
      'wallOfFameCtaSubtitle': 'Место навсегда, на всю жизнь.',
      'alreadyOnWallOfFame': 'Ты уже на Стене Славы!',
      'nameHint': 'Твоё имя',
      'claimYourSpot': 'Занять своё место',
      'seeWallOfFame': 'Посмотреть Стену Славы',
      'nameRequired': 'Пожалуйста, введи имя.',
      'nameTooShort': 'Имя должно содержать не менее 3 символов.',
      'nameTooLong': 'Имя должно быть не длиннее 20 символов.',
      'nameInvalidChars': 'Разрешены только буквы, цифры, пробелы, _ и -.',
      'nameNotAllowed': 'Это имя недопустимо. Пожалуйста, выбери другое.',
      'nameTaken': 'Это имя уже занято.',
      'wallOfFameTitle': 'Стена Славы',
      'wallOfFameLoadError': 'Не удалось загрузить Стену Славы.',
      'retry': 'Повторить',
      'wallOfFameEmpty': 'Пока нет имён. Будь первым!',
      'thankYouHeading': 'Спасибо!',
      'thankYouCta': 'Это значит очень много!',
    },
    'ko': {
      'appTitle': '1유로만 주세요',
      'subtitle': '동기부여가 되고, 감동적이고, 재미있는 감사 편지를 받게 될 거예요.',
      'sendOneEuro': '1유로 보내기',
      'purchaseFailed': '결제에 실패했습니다.',
      'addedToWallOfFame': '명예의 전당에 이름이 올랐어요!',
      'billingUnavailable': '지금은 결제를 이용할 수 없습니다.',
      'restorePurchases': '구매 복원',
      'restoring': '복원 중...',
      'wishlistTitle': '나의 작은 위시리스트 ✨',
      'wishlistSchool': '아이들을 좋은 학교에 보내기',
      'wishlistHouse': '작은 집 마련하기',
      'wishlistCar': '전기차 구매하기',
      'wishlistGame': 'GTA VI',
      'wallOfFameCtaTitle': '명예의 전당에 이름을 올리고 싶으신가요?',
      'wallOfFameCtaSubtitle': '평생 유지되는 자리예요.',
      'alreadyOnWallOfFame': '이미 명예의 전당에 올라 있어요!',
      'nameHint': '당신의 이름',
      'claimYourSpot': '자리 차지하기',
      'seeWallOfFame': '명예의 전당 보기',
      'nameRequired': '이름을 입력해 주세요.',
      'nameTooShort': '이름은 최소 3자 이상이어야 합니다.',
      'nameTooLong': '이름은 20자를 넘을 수 없습니다.',
      'nameInvalidChars': '문자, 숫자, 공백, _ 와 - 만 사용할 수 있습니다.',
      'nameNotAllowed': '허용되지 않는 이름입니다. 다른 이름을 선택해 주세요.',
      'nameTaken': '이미 사용 중인 이름입니다.',
      'wallOfFameTitle': '명예의 전당',
      'wallOfFameLoadError': '명예의 전당을 불러올 수 없습니다.',
      'retry': '다시 시도',
      'wallOfFameEmpty': '아직 이름이 없어요. 첫 번째가 되어보세요!',
      'thankYouHeading': '감사합니다!',
      'thankYouCta': '정말 큰 의미가 있어요!',
    },
    'ja': {
      'appTitle': '1ユーロください',
      'subtitle': 'やる気が出て、感動して、ちょっと笑えるお礼の手紙が届きます。',
      'sendOneEuro': '1ユーロ送る',
      'purchaseFailed': '購入に失敗しました。',
      'addedToWallOfFame': '殿堂入りしました！',
      'billingUnavailable': '現在お支払い機能はご利用いただけません。',
      'restorePurchases': '購入を復元',
      'restoring': '復元中…',
      'wishlistTitle': '私のささやかな願いごとリスト ✨',
      'wishlistSchool': '子どもたちを良い学校に通わせる',
      'wishlistHouse': '小さな家を持つ',
      'wishlistCar': '電気自動車を買う',
      'wishlistGame': 'GTA VI',
      'wallOfFameCtaTitle': '殿堂に名前を残しませんか？',
      'wallOfFameCtaSubtitle': '一生ものの、永久枠です。',
      'alreadyOnWallOfFame': 'すでに殿堂入りしています！',
      'nameHint': 'お名前',
      'claimYourSpot': '枠を獲得する',
      'seeWallOfFame': '殿堂を見る',
      'nameRequired': '名前を入力してください。',
      'nameTooShort': '名前は3文字以上にしてください。',
      'nameTooLong': '名前は20文字以内にしてください。',
      'nameInvalidChars': '使えるのは文字、数字、スペース、_ と - のみです。',
      'nameNotAllowed': 'その名前は使用できません。別の名前を選んでください。',
      'nameTaken': 'その名前はすでに使われています。',
      'wallOfFameTitle': '殿堂',
      'wallOfFameLoadError': '殿堂を読み込めませんでした。',
      'retry': '再試行',
      'wallOfFameEmpty': 'まだ名前がありません。最初のひとりになりましょう！',
      'thankYouHeading': 'ありがとう！',
      'thankYouCta': 'それはとても嬉しいです！',
    },
    'it': {
      'appTitle': 'Per favore, dammi 1 euro',
      'subtitle':
          'Riceverai una lettera di ringraziamento motivante, emozionante e divertente.',
      'sendOneEuro': 'Invia 1 euro',
      'purchaseFailed': 'Acquisto non riuscito.',
      'addedToWallOfFame': 'Sei nella Bacheca della Fama!',
      'billingUnavailable': 'I pagamenti non sono disponibili al momento.',
      'restorePurchases': 'Ripristina acquisti',
      'restoring': 'Ripristino in corso...',
      'wishlistTitle': 'La mia piccola lista dei desideri ✨',
      'wishlistSchool': 'Mandare i miei figli in una buona scuola',
      'wishlistHouse': 'Avere una piccola casa',
      'wishlistCar': "Comprare un'auto elettrica",
      'wishlistGame': 'GTA VI',
      'wallOfFameCtaTitle': 'Vuoi il tuo nome nella Bacheca della Fama?',
      'wallOfFameCtaSubtitle': 'Un posto a vita, per sempre.',
      'alreadyOnWallOfFame': 'Sei già nella Bacheca della Fama!',
      'nameHint': 'Il tuo nome',
      'claimYourSpot': 'Prenota il tuo posto',
      'seeWallOfFame': 'Guarda la Bacheca della Fama',
      'nameRequired': 'Inserisci un nome, per favore.',
      'nameTooShort': 'Il nome deve avere almeno 3 caratteri.',
      'nameTooLong': 'Il nome deve avere massimo 20 caratteri.',
      'nameInvalidChars': 'Sono ammessi solo lettere, numeri, spazi, _ e -.',
      'nameNotAllowed': 'Questo nome non è consentito. Scegline un altro.',
      'nameTaken': 'Questo nome è già stato preso.',
      'wallOfFameTitle': 'Bacheca della Fama',
      'wallOfFameLoadError': 'Impossibile caricare la Bacheca della Fama.',
      'retry': 'Riprova',
      'wallOfFameEmpty': 'Ancora nessun nome. Sii il primo!',
      'thankYouHeading': 'Grazie!',
      'thankYouCta': 'Questo significa molto!',
    },
    'fr': {
      'appTitle': "S'il te plaît, donne-moi 1 euro",
      'subtitle':
          'Tu recevras une lettre de remerciement motivante, émouvante et drôle.',
      'sendOneEuro': 'Envoyer 1 euro',
      'purchaseFailed': "Échec de l'achat.",
      'addedToWallOfFame': 'Tu es sur le Mur de la Renommée !',
      'billingUnavailable': 'Les paiements ne sont pas disponibles pour le moment.',
      'restorePurchases': 'Restaurer les achats',
      'restoring': 'Restauration en cours...',
      'wishlistTitle': 'Ma petite liste de souhaits ✨',
      'wishlistSchool': 'Envoyer mes enfants dans une bonne école',
      'wishlistHouse': 'Avoir une petite maison',
      'wishlistCar': 'Acheter une voiture électrique',
      'wishlistGame': 'GTA VI',
      'wallOfFameCtaTitle': 'Tu veux voir ton nom sur le Mur de la Renommée ?',
      'wallOfFameCtaSubtitle': 'Une place à vie, pour toujours.',
      'alreadyOnWallOfFame': 'Tu es déjà sur le Mur de la Renommée !',
      'nameHint': 'Ton nom',
      'claimYourSpot': 'Réserve ta place',
      'seeWallOfFame': 'Voir le Mur de la Renommée',
      'nameRequired': "Merci d'entrer un nom.",
      'nameTooShort': 'Le nom doit contenir au moins 3 caractères.',
      'nameTooLong': 'Le nom doit contenir au maximum 20 caractères.',
      'nameInvalidChars':
          'Seuls les lettres, chiffres, espaces, _ et - sont autorisés.',
      'nameNotAllowed': "Ce nom n'est pas autorisé. Choisis-en un autre.",
      'nameTaken': 'Ce nom est déjà pris.',
      'wallOfFameTitle': 'Mur de la Renommée',
      'wallOfFameLoadError': 'Impossible de charger le Mur de la Renommée.',
      'retry': 'Réessayer',
      'wallOfFameEmpty': 'Pas encore de noms. Sois le premier !',
      'thankYouHeading': 'Merci !',
      'thankYouCta': 'Ça compte énormément !',
    },
    'es': {
      'appTitle': 'Por favor, dame 1 euro',
      'subtitle':
          'Recibirás una carta de agradecimiento motivadora, emotiva y divertida.',
      'sendOneEuro': 'Enviar 1 euro',
      'purchaseFailed': 'La compra ha fallado.',
      'addedToWallOfFame': '¡Estás en el Muro de la Fama!',
      'billingUnavailable': 'Los pagos no están disponibles en este momento.',
      'restorePurchases': 'Restaurar compras',
      'restoring': 'Restaurando...',
      'wishlistTitle': 'Mi pequeña lista de deseos ✨',
      'wishlistSchool': 'Que mis hijos vayan a una buena escuela',
      'wishlistHouse': 'Tener una casa pequeña',
      'wishlistCar': 'Comprar un coche eléctrico',
      'wishlistGame': 'GTA VI',
      'wallOfFameCtaTitle': '¿Quieres tu nombre en el Muro de la Fama?',
      'wallOfFameCtaSubtitle': 'Un lugar de por vida, para siempre.',
      'alreadyOnWallOfFame': '¡Ya estás en el Muro de la Fama!',
      'nameHint': 'Tu nombre',
      'claimYourSpot': 'Reclama tu lugar',
      'seeWallOfFame': 'Ver el Muro de la Fama',
      'nameRequired': 'Por favor, introduce un nombre.',
      'nameTooShort': 'El nombre debe tener al menos 3 caracteres.',
      'nameTooLong': 'El nombre debe tener 20 caracteres como máximo.',
      'nameInvalidChars': 'Solo se permiten letras, números, espacios, _ y -.',
      'nameNotAllowed': 'Ese nombre no está permitido. Elige otro.',
      'nameTaken': 'Ese nombre ya está en uso.',
      'wallOfFameTitle': 'Muro de la Fama',
      'wallOfFameLoadError': 'No se pudo cargar el Muro de la Fama.',
      'retry': 'Reintentar',
      'wallOfFameEmpty': '¡Aún no hay nombres. Sé el primero!',
      'thankYouHeading': '¡Gracias!',
      'thankYouCta': '¡Eso significa mucho!',
    },
    'de': {
      'appTitle': 'Bitte gib mir 1 Euro',
      'subtitle':
          'Du bekommst einen motivierenden, bewegenden und lustigen Dankesbrief.',
      'sendOneEuro': '1 Euro senden',
      'purchaseFailed': 'Kauf fehlgeschlagen.',
      'addedToWallOfFame': 'Du stehst auf der Ruhmeswand!',
      'billingUnavailable': 'Zahlungen sind gerade nicht verfügbar.',
      'restorePurchases': 'Käufe wiederherstellen',
      'restoring': 'Wird wiederhergestellt...',
      'wishlistTitle': 'Meine kleine Wunschliste ✨',
      'wishlistSchool': 'Meine Kinder auf eine gute Schule schicken',
      'wishlistHouse': 'Ein kleines Haus besitzen',
      'wishlistCar': 'Ein Elektroauto kaufen',
      'wishlistGame': 'GTA VI',
      'wallOfFameCtaTitle': 'Möchtest du deinen Namen auf der Ruhmeswand?',
      'wallOfFameCtaSubtitle': 'Ein Platz fürs Leben, für immer.',
      'alreadyOnWallOfFame': 'Du stehst schon auf der Ruhmeswand!',
      'nameHint': 'Dein Name',
      'claimYourSpot': 'Sichere dir deinen Platz',
      'seeWallOfFame': 'Ruhmeswand ansehen',
      'nameRequired': 'Bitte gib einen Namen ein.',
      'nameTooShort': 'Der Name muss mindestens 3 Zeichen haben.',
      'nameTooLong': 'Der Name darf höchstens 20 Zeichen haben.',
      'nameInvalidChars':
          'Erlaubt sind nur Buchstaben, Zahlen, Leerzeichen, _ und -.',
      'nameNotAllowed': 'Dieser Name ist nicht erlaubt. Bitte wähle einen anderen.',
      'nameTaken': 'Dieser Name ist bereits vergeben.',
      'wallOfFameTitle': 'Ruhmeswand',
      'wallOfFameLoadError': 'Die Ruhmeswand konnte nicht geladen werden.',
      'retry': 'Erneut versuchen',
      'wallOfFameEmpty': 'Noch keine Namen. Sei der Erste!',
      'thankYouHeading': 'Danke!',
      'thankYouCta': 'Das bedeutet mir sehr viel!',
    },
    'nl': {
      'appTitle': 'Geef me alsjeblieft 1 euro',
      'subtitle': 'Je krijgt een motiverende, ontroerende en grappige bedankbrief.',
      'sendOneEuro': 'Stuur 1 euro',
      'purchaseFailed': 'Aankoop mislukt.',
      'addedToWallOfFame': 'Je staat op de Roemhal!',
      'billingUnavailable': 'Betalingen zijn nu niet beschikbaar.',
      'restorePurchases': 'Aankopen herstellen',
      'restoring': 'Bezig met herstellen...',
      'wishlistTitle': 'Mijn kleine verlanglijstje ✨',
      'wishlistSchool': 'Mijn kinderen naar een goede school laten gaan',
      'wishlistHouse': 'Een klein huis hebben',
      'wishlistCar': 'Een elektrische auto kopen',
      'wishlistGame': 'GTA VI',
      'wallOfFameCtaTitle': 'Wil je je naam op de Roemhal?',
      'wallOfFameCtaSubtitle': 'Een plek voor het leven, voor altijd.',
      'alreadyOnWallOfFame': 'Je staat al op de Roemhal!',
      'nameHint': 'Jouw naam',
      'claimYourSpot': 'Claim je plek',
      'seeWallOfFame': 'Bekijk de Roemhal',
      'nameRequired': 'Voer een naam in, alsjeblieft.',
      'nameTooShort': 'De naam moet minstens 3 tekens lang zijn.',
      'nameTooLong': 'De naam mag maximaal 20 tekens lang zijn.',
      'nameInvalidChars': 'Alleen letters, cijfers, spaties, _ en - zijn toegestaan.',
      'nameNotAllowed': 'Deze naam is niet toegestaan. Kies een andere.',
      'nameTaken': 'Deze naam is al in gebruik.',
      'wallOfFameTitle': 'Roemhal',
      'wallOfFameLoadError': 'De Roemhal kon niet worden geladen.',
      'retry': 'Opnieuw proberen',
      'wallOfFameEmpty': 'Nog geen namen. Wees de eerste!',
      'thankYouHeading': 'Bedankt!',
      'thankYouCta': 'Dat betekent heel veel!',
    },
  };
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.supportedLocales.any((l) => l.languageCode == locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async => AppLocalizations(locale);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
