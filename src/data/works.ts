import type { Lang } from '../i18n/strings';

export type WorkStatus = 'live' | 'beta' | 'review';

export interface LocalizedField {
  tr: string;
  en: string;
}
export interface LocalizedList {
  tr: string[];
  en: string[];
}
export interface LocalizedFeatures {
  tr: { label: string; value: string }[];
  en: { label: string; value: string }[];
}

export interface StoreUrls {
  play?: string;
  appStore?: string;
}

export interface Work {
  id: string;
  slug: string;
  name: string;
  status: WorkStatus;
  category: LocalizedField;
  platform: LocalizedField;
  tagline: LocalizedField;
  intro: LocalizedField;
  features: LocalizedFeatures;
  story: LocalizedList;
  year: string;
  deviceFill: string;
  deviceTextColor: string;
  devicePreview: string; // intentionally one phrase, mostly TR-flavored
  heroImage: string;
  cardImage: string;
  storeUrls?: StoreUrls;
  links?: { label: LocalizedField; href: string }[];
}

export const works: Work[] = [
  {
    id: 'SW-001',
    slug: 'masalanlat',
    name: 'MasalAnlat',
    status: 'live',
    category: { tr: 'Ses · Hikâye', en: 'Audio · Story' },
    platform: { tr: 'Android (yakında iOS)', en: 'Android (iOS soon)' },
    tagline: {
      tr: 'Türkiye’den ve dünyadan masallar, sesle anlatılmış — elli masal, on ses.',
      en: 'Tales from Türkiye and around the world, told aloud — fifty stories, ten voices.',
    },
    intro: {
      tr: 'MasalAnlat, acele etmeyen bir masal okuyucusudur. Grimm, Andersen, La Fontaine ile Türk ve Doğu masalları yan yana; orijinaline sadık elli masal ve elli fıkra, on farklı ses tarafından anlatılır. Hangi yola sapacağını seçmek isteyen çocuklar için dallanmalı interaktif bir okuyucu eşlik eder.',
      en: 'MasalAnlat is a folk tales reader that takes its time. Grimm, Andersen, La Fontaine, alongside Turkish and Eastern tales — fifty stories and fifty jokes, faithful to the originals, narrated by ten different voices. An interactive branching reader sits alongside, for children who want to choose where the story turns next.',
    },
    features: {
      tr: [
        { label: '50 + 50', value: 'Türkiye ve dünyanın en sevilen masallarından elli tanesi, on tanesi fıkra — orijinaline sadık.' },
        { label: 'On ses', value: 'Beş kadın, beş erkek; Google Chirp 3 HD ile kaydedildi — sıcak, sakin, karakterli.' },
        { label: 'Dallanmalı okuyucu', value: 'Bazı masallarda kahramanın hangi yola sapacağına çocuk karar verir.' },
        { label: 'Önce çevrimdışı', value: 'Masallar ve sesler cihazda. Uyku saatinde bağlantı gerekmez.' },
      ],
      en: [
        { label: '50 + 50', value: 'Fifty of the most-loved tales from Türkiye and around the world, plus fifty short jokes — faithful to the originals.' },
        { label: 'Ten voices', value: 'Five women and five men, recorded with Google Chirp 3 HD — warm, unhurried, character-rich.' },
        { label: 'Branching reader', value: 'Some stories let the child decide which path the hero takes next.' },
        { label: 'Offline-first', value: 'Tales and audio live on the device. No connection needed at bedtime.' },
      ],
    },
    story: {
      tr: [
        'MasalAnlat sessiz bir soruyla başladı: çocuk içerikleri neden bu kadar pürüzsüzleşmiş? Hem klasik Avrupa masallarının (Grimm, Andersen, La Fontaine) hem de Türk ve Doğu masallarının dokusu var — kazanan kurtlar, kaybeden cadılar, yanlış cevabı veren şehzadeler. O dokuyu koruduk ve üzerine bir ebeveynin hızında okuyan bir ses ekledik.',
        'Elli masalı on sesle kaydetmek beklediğimizden uzun sürdü. Teknoloji kolay kısımdı; her anlatıcının nasıl ses çıkaracağını seçmek — cümleler arasında gülen kadın, neredeyse fısıldayan yaşlı adam — haftalarca dinlemek istedi.',
        'Dallanmalı okuyucu şimdilik küçük. Birkaç masal dinleyicinin sonraki adımı seçmesine izin veriyor. Bu bölümü yavaşça büyüteceğiz, masal masal.',
      ],
      en: [
        "MasalAnlat began as a quiet question: why does so much children's content feel sanded down? Both the classic European tradition (Grimm, Andersen, La Fontaine) and the Turkish and Eastern traditions have texture — wolves who win, witches who lose, princes who get the wrong answer. We kept that texture and added a voice that reads at the speed a parent would.",
        'Recording fifty tales in ten voices took longer than we expected. The technology was the easy part; choosing how each narrator sounded — the woman who laughs between sentences, the older man who almost whispers — took weeks of listening.',
        "The branching reader is small for now. A handful of tales let the listener pick what comes next. We'll grow that part slowly, one tale at a time.",
      ],
    },
    year: '2026',
    deviceFill: 'linear-gradient(160deg, #C66B2A 0%, #6A2A18 100%)',
    deviceTextColor: '#FBE9CC',
    devicePreview: 'Bir varmış, bir yokmuş…',
    heroImage: '/screens/masalanlat-launch.jpg',
    cardImage: '/screens/masalanlat-app.jpg',
    storeUrls: {
      play: 'https://play.google.com/store/apps/details?id=com.masalanlat.app',
      appStore: '#masalanlat-appstore-soon',
    },
  },
  {
    id: 'SW-002',
    slug: 'kozmetify',
    name: 'Kozmetify',
    status: 'beta',
    category: { tr: 'Ticaret · AI', en: 'Commerce · AI' },
    platform: { tr: 'Android', en: 'Android' },
    tagline: {
      tr: 'Kozmetik, dürüst fiyatla — Türkiye’nin her mağazasında.',
      en: 'Cosmetics priced honestly, across every Turkish retailer.',
    },
    intro: {
      tr: 'Kozmetify, Türkiye’deki perakendeciler arasında kozmetik fiyatlarını karşılaştırır ve etiketin ardındaki gerçek maliyeti gösterir. Küçük bir AI yardımcısı, içerik listelerini ve pazarlama dilini sade Türkçe ile yorumlar.',
      en: 'Kozmetify compares the price of cosmetics across Turkish retailers and surfaces the real cost behind a label, with a small AI assistant that helps you read between the lines of ingredient lists and marketing claims.',
    },
    features: {
      tr: [
        { label: 'Mağaza karşılaştırma', value: 'Aynı ürünü tüm büyük perakendecilerde yan yana ve dürüstçe sıralanmış görün.' },
        { label: 'İçerik merceği', value: 'Yerleşik yardımcı, ürünün içinde ne olduğunu sade Türkçeyle anlatır.' },
        { label: 'Pro paketi', value: 'Küçük tek seferlik bir yükseltme, daha derin karşılaştırmaları ve reklamsız gezinmeyi açar.' },
        { label: 'Türkiye için tasarlandı', value: 'Yerel mağazalar, yerel fiyatlar, yerel dil — önce Türkiye pazarına göre.' },
      ],
      en: [
        { label: 'Cross-store pricing', value: 'See the same product at every major retailer side by side, sorted honestly.' },
        { label: 'Ingredient lens', value: 'A built-in assistant explains what is in a product, in plain Turkish.' },
        { label: 'Pro tier', value: 'A small one-time upgrade unlocks deeper comparisons and ad-free browsing.' },
        { label: 'Built for Türkiye', value: 'Local stores, local prices, local language — designed first for the Turkish market.' },
      ],
    },
    story: {
      tr: [
        'Kozmetify, beş sekme arasında serum fiyatlarını karşılaştırmaya çalışılan uzun bir akşamdan sonra başladı. Türkiye’de kozmetik fiyatları hızlı hareket ediyor; aynı ürün, aynı haftada iki mağaza arasında yarı yarıya değişebiliyor.',
        'Her ekran arasına banner doldurulmuş geçiş reklamları koymuyoruz — erken kullanıcılar açıkça bunlardan nefret ettiklerini söyledi. Uygulama altta küçük bir banner gösterir; gerisini küçük bir Pro yükseltmesi karşılar.',
        'En dikkat ettiğimiz kısım AI yardımcısı. İddialar uydurmuyor; etiketin gerçekten ne dediğini anlatıyor — bilmediği yerde de "bilmiyorum" diyor.',
      ],
      en: [
        'Kozmetify started after a long evening of comparing serum prices across five tabs. Cosmetics pricing in Turkey moves quickly, and the same product can swing by half its price between two stores in the same week.',
        'We do not run banner-stuffed interstitials between every screen — early testers told us, plainly, that they hated those. The app shows one small banner at the bottom and that is it. The rest is paid for by a tiny Pro upgrade.',
        'The AI assistant is the part we are most careful about. It does not invent claims, it explains what the label actually says — and when it does not know, it says so.',
      ],
    },
    year: '2026',
    deviceFill: 'linear-gradient(160deg, #E59AAE 0%, #5A2A37 100%)',
    deviceTextColor: '#FFE9EF',
    devicePreview: 'Karşılaştır. Karar ver. Kazan.',
    heroImage: '/screens/kozmetify-launch.jpg',
    cardImage: '/screens/kozmetify-app.jpg',
    storeUrls: {
      play: '#kozmetify-play-soon',
      appStore: '#kozmetify-appstore-soon',
    },
  },
  {
    id: 'SW-003',
    slug: 'cauldroncrush',
    name: 'CauldronCrush',
    status: 'live',
    category: { tr: 'Oyun · Bulmaca', en: 'Game · Puzzle' },
    platform: { tr: 'Android (Unity 6)', en: 'Android (Unity 6)' },
    tagline: {
      tr: 'Bir cadı, bir kazan ve sakin bir bulmaca saati.',
      en: 'A cozy alchemy puzzle. A witch, a cauldron, a quiet hour.',
    },
    intro: {
      tr: 'CauldronCrush, küçük bir simya tezgâhının etrafında kurulmuş günlük bir tap-group bulmacasıdır. Kazan bir tarif ister, cadının doğru malzemelere ihtiyacı vardır, sen de iyi karışanları parmağınla bir araya getirirsin — yavaş, sıcak, asla cezalandırmadan.',
      en: 'CauldronCrush is a casual tap-group puzzle built around a small alchemy bench. The cauldron asks for a recipe, the witch needs the right ingredients, and your tap groups together what brews well — slow, warm, and never punishing.',
    },
    features: {
      tr: [
        { label: 'Tap-group', value: 'Match-3’ün daha cana yakın kuzeni. Aynı malzemeden oluşan herhangi bir kümeye dokunup birleştir.' },
        { label: 'Tarif hedefleri', value: 'Her bölüm tamamlanacak küçük bir tariftir — skor kovalama yok, seri sayacı yok.' },
        { label: 'Simya güçleri', value: 'Zor geceler için altı kaynar destek (dondur, hamle, bomba, çekiç, kasırga, gazap).' },
        { label: 'Unity 6 ile yapıldı', value: 'Sıfırdan Unity 6 ile, özel bir sıcak renk paleti ve elden ayarlı animasyonlarla kuruldu.' },
      ],
      en: [
        { label: 'Tap-group', value: 'A friendlier cousin of match-three. Tap any cluster of like ingredients to combine them.' },
        { label: 'Recipe goals', value: 'Each level is a small recipe to complete — not a score chase, not a streak meter.' },
        { label: 'Alchemy boosts', value: 'Six brewed boosts (freeze, moves, bomb, hammer, cyclone, wrath) for the trickier nights.' },
        { label: 'Built in Unity 6', value: 'Built ground-up in Unity 6 with a custom cozy color script and hand-tuned animations.' },
      ],
    },
    story: {
      tr: [
        'CauldronCrush’ın ilk yapımı bir haftalık bir deney olarak başlamıştı. Neredeyse bir yıl sonra stüdyonun en sevilen iç projesi oldu — akşamları sebepsiz açılan tek şey.',
        'Skor döngüleri, seriler, liderlik tabloları denedik. Hiçbiri doğru hissetmedi. Çıkan sürüm en sakin olanı — tarifi bitir, kazanın kabardığını izle, sıradakine geç.',
        'Slot makinesi taklidi yapmayan bir günlük bulmaca yayınlamanın sessiz bir gururu var. Ekonomi dürüst: altı küçük destek paketi, her biri adil fiyatlı; gerisi ücretsiz oynanır.',
      ],
      en: [
        "The first build of CauldronCrush was meant to be a one-week experiment. Almost a year later it is the studio's most-loved internal project, and the only one that gets opened in the evening without a reason.",
        'We tried scoring loops, streaks, leaderboards. None of them felt right. The version that shipped is the calmest one — finish the recipe, watch the cauldron bubble, move on to the next.',
        'There is a quiet pride in releasing a casual puzzle that does not pretend to be a slot machine. The economy is honest: six small boost packs, each priced fairly, and the rest of the game played free.',
      ],
    },
    year: '2026',
    deviceFill: 'linear-gradient(160deg, #6E4DB5 0%, #2A1B47 100%)',
    deviceTextColor: '#E8DEFF',
    devicePreview: 'Tarifi karıştır ✦',
    heroImage: '/screens/cauldroncrush-launch.jpg',
    cardImage: '/screens/cauldroncrush-app.jpg',
    storeUrls: {
      play: 'https://play.google.com/store/apps/details?id=com.aestheticphonesq.brewburst',
      appStore: '#cauldroncrush-appstore-soon',
    },
  },
  {
    id: 'SW-004',
    slug: 'vitalboost',
    name: 'VitalBoost',
    status: 'review',
    category: { tr: 'Sağlık · AI', en: 'Health · AI' },
    platform: { tr: 'Android', en: 'Android' },
    tagline: {
      tr: 'Etikete bak, gerçeği sade dilde öğren.',
      en: 'Point at any food label, get the truth in plain words.',
    },
    intro: {
      tr: 'VitalBoost cebe sığan bir gıda etiketi yardımcısıdır. Telefonu herhangi bir ürüne tut; bir AI hattı küçük yazıyı sade dile çevirir — içinde ne var, ne yapar ve sepetinde yerini hak ediyor mu.',
      en: 'VitalBoost is a pocket food-label assistant. Point your phone at any product, and an AI pipeline distills the small print into plain words — what is in it, what it does, and whether it deserves a place in your basket.',
    },
    features: {
      tr: [
        { label: 'Tek karede tarama', value: 'Bir etiketi yakala, saniyeler içinde yapılandırılmış bir özet al.' },
        { label: 'Beş motorlu yedek', value: 'Gemini, Mistral, OpenRouter, Groq — beş AI sağlayıcı dayanıklılık için sıraya dizilmiş.' },
        { label: 'Veri satışı yok', value: 'Taramalar işlenir ve unutulur. Sağlık bilgilerinizi satmayız, paylaşmayız.' },
        { label: 'Sade dil', value: 'Besin jargonu, yorgun bir ebeveynin marketin orta yerinde okuyabileceği dile çevrilir.' },
      ],
      en: [
        { label: 'One-shot scan', value: 'Capture a label and get a structured nutrition summary in seconds.' },
        { label: 'Five-engine fallback', value: 'Gemini, Mistral, OpenRouter, Groq — five AI providers, queued for resilience.' },
        { label: 'No data sale', value: 'Scans are processed and forgotten. We do not sell or share your health information.' },
        { label: 'Plain language', value: 'Nutrition jargon translated into language a tired parent can read at the supermarket.' },
      ],
    },
    story: {
      tr: [
        'VitalBoost — başlangıçta ScanSense, kısa süre MediScribe olarak bilindi — markette küçük yazıyı okuyamayan bir yakının için bir araç olarak başladı. Stüdyodan arkadaşlardan en çok mesaj alan ürün oldu.',
        'Beş sağlayıcılı yedek, romantik değil ama gerekli. Bir API takıldığında diğeri devralır. Sonuç: market koridorunda zayıf bağlantıda bile neredeyse her zaman cevap veren bir uygulama.',
        'VitalBoost’u kapalı testten yavaş yavaş çıkarıyoruz. Sağlık içeriği sabır ister.',
      ],
      en: [
        "VitalBoost — originally known as ScanSense and briefly as MediScribe — started as a tool for someone in the team's family who could not read tiny ingredient print at the store. It grew into the thing in the studio that gets the most messages from friends.",
        'The five-provider fallback is unromantic but necessary. When one API stalls, the next picks up. The result is an app that almost always answers, even on a thin connection in a supermarket aisle.',
        'We are taking VitalBoost slowly through closed testing. Health content deserves patience.',
      ],
    },
    year: '2026',
    deviceFill: 'linear-gradient(160deg, #4FA37B 0%, #1B3F2D 100%)',
    deviceTextColor: '#E5F5EC',
    devicePreview: 'Tara · Anla · Karar ver',
    heroImage: '/screens/vitalboost-launch.jpg',
    cardImage: '/screens/vitalboost-app.jpg',
    storeUrls: {
      play: '#vitalboost-play-soon',
      appStore: '#vitalboost-appstore-soon',
    },
  },
];

export function getWork(slug: string): Work | undefined {
  return works.find((w) => w.slug === slug);
}

export function getNeighbors(slug: string) {
  const idx = works.findIndex((w) => w.slug === slug);
  return {
    prev: idx > 0 ? works[idx - 1] : undefined,
    next: idx >= 0 && idx < works.length - 1 ? works[idx + 1] : undefined,
  };
}
