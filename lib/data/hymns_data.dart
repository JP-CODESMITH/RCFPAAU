import '../models/hymn.dart';

/// Contains the hymn library. The dataset mirrors the structure of the
/// original RCFPAAU app (number, title, author, meter, tune, category,
/// scripture reference and verses).
///
/// A curated selection of hymns is bundled here; the app is designed so the
/// full 800+ hymn book can be added to this list.
class HymnLibrary {
  HymnLibrary._();

  static final List<Hymn> all = <Hymn>[..._hymns];

  static List<Hymn> byCategory(String category) =>
      all.where((h) => h.category == category).toList();

  static Hymn? byNumber(int num) {
    for (final h in all) {
      if (h.num == num) return h;
    }
    return null;
  }

  static List<String> get categories {
    final set = <String>{};
    for (final h in all) {
      if (h.category != null && h.category!.isNotEmpty) set.add(h.category!);
    }
    return set.toList()..sort();
  }

  /// Search by number, title or lyrics.
  static List<Hymn> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return all;
    final numQuery = int.tryParse(q);
    return all.where((h) {
      if (numQuery != null && h.num == numQuery) return true;
      if (h.title.toLowerCase().contains(q)) return true;
      if ((h.author ?? '').toLowerCase().contains(q)) return true;
      for (final s in h.stanzas) {
        for (final l in s.lines) {
          if (l.toLowerCase().contains(q)) return true;
        }
      }
      return false;
    }).toList();
  }
}

const _hymns = <Hymn>[
  Hymn(
    num: 1,
    title: 'Immortal, Invisible, God Only Wise',
    category: 'Praise & Worship',
    meter: '11.11.11.11.',
    author: 'Walter C. Smith (1867)',
    tune: 'ST. DENIO',
    scripture: 'Ps. 90:2',
    stanzas: [
      Stanza([
        'Immortal, invisible, God only wise,',
        'In light inaccessible hid from our eyes,',
        'Most blessed, most glorious, the Ancient of Days,',
        'Almighty, victorious, Thy great name we praise.',
      ]),
      Stanza([
        'Unresting, unhasting, and silent as light,',
        'Not wanting, nor wasting, Thou rulest in might;',
        'Thy justice like mountains high soaring above,',
        'Thy clouds which are fountains of goodness and love.',
      ]),
      Stanza([
        'To all, life Thou givest, to both great and small;',
        'In all life Thou livest, the true life of all;',
        'We blossom and flourish as leaves on the tree,',
        'And wither and perish, but naught changes Thee.',
      ]),
    ],
  ),
  Hymn(
    num: 2,
    title: 'Praise, O Praise Our God and King',
    category: 'Praise & Worship',
    meter: '7.7.7.7.7.7.',
    author: 'H. W. Baker (1839)',
    tune: 'MONKLAND',
    scripture: 'Dan. 3:26',
    stanzas: [
      Stanza([
        'Praise, O praise our God and King,',
        'Hymns of adoration sing;',
        'For His mercies still endure,',
        'Ever faithful, ever sure.',
      ]),
      Stanza([
        'Praise Him in the field and flood,',
        'Praise Him while the storm is high,',
        'Praise Him when the wind is still,',
        'Ever faithful, ever sure.',
      ]),
    ],
  ),
  Hymn(
    num: 3,
    title: 'Praise, My Soul, the King of Heaven',
    category: 'Praise & Worship',
    meter: '8.7.8.7.8.7.',
    author: 'Henry Francis Lyte (1834)',
    tune: 'PRAISE, MY SOUL',
    scripture: 'Ps. 103:1-2',
    stanzas: [
      Stanza([
        'Praise, my soul, the King of heaven;',
        'To His feet thy tribute bring;',
        'Ransomed, healed, restored, forgiven,',
        'Who like me His praise should sing?',
        'Praise Him! praise Him! praise Him!',
      ]),
    ],
  ),
  Hymn(
    num: 4,
    title: 'Give to the Winds Thy Fears',
    category: 'Trust & Comfort',
    meter: 'S.M.',
    author: 'Paul Gerhardt; tr. John Wesley',
    scripture: 'Ps. 37:5',
    stanzas: [
      Stanza([
        'Give to the winds thy fears;',
        'Hope, and be un-dismayed;',
        'God hears thy sighs and counts thy tears,',
        'God shall lift up thy head.',
      ]),
    ],
  ),
  Hymn(
    num: 5,
    title: 'Search Me, O God, and Know My Heart',
    category: 'Repentance & Renewal',
    meter: 'L.M.',
    author: 'Frances Ridley Havergal',
    scripture: 'Ps. 139:23-24',
    stanzas: [
      Stanza([
        'Search me, O God, and know my heart today;',
        'Try me, O Saviour, know my thoughts, I pray;',
        'See if there be some wicked way in me;',
        'Cleanse me from every sin, and set me free.',
      ]),
      Stanza([
        'I praise Thee, Lord, for cleansing me from sin;',
        'Fulfil in me Thy will, and let Thy Spirit reign.',
      ]),
    ],
  ),
  Hymn(
    num: 6,
    title: 'I Know Whom I Have Believed',
    category: 'Salvation',
    meter: '8.6.8.6. D.',
    author: 'D. W. Whittle (1876)',
    tune: 'EL NATHAN',
    scripture: '2 Tim. 1:12',
    stanzas: [
      Stanza([
        'I know not why God s wondrous grace',
        'To me He hath made known,',
        'Nor why, unworthy, Christ in love',
        'Redeemed me for His own.',
      ]),
      Stanza([
        'I know not how this saving faith',
        'To me He did impart,',
        'Nor how believing in His word',
        'Wrought peace within my heart.',
      ]),
      Stanza([
        'I know not what of good or ill',
        'May be reserved for me,',
        'Of weary ways or golden days,',
        'Before His face I see.',
      ]),
      Stanza([
        'I know not when my Lord may come,',
        'At night or noonday fair,',
        'Nor if I walk the vale with Him,',
        'Or meet Him in the air.',
      ]),
    ],
  ),
  Hymn(
    num: 7,
    title: 'Amazing Grace',
    category: 'Salvation',
    meter: 'C.M.',
    author: 'John Newton (1779)',
    tune: 'NEW BRITAIN',
    scripture: 'Eph. 2:8',
    stanzas: [
      Stanza([
        'Amazing grace! how sweet the sound,',
        'That saved a wretch like me!',
        'I once was lost, but now am found,',
        'Was blind, but now I see.',
      ]),
      Stanza([
        "Twas grace that taught my heart to fear,",
        'And grace my fears relieved;',
        'How precious did that grace appear',
        'The hour I first believed.',
      ]),
      Stanza([
        'Through many dangers, toils, and snares,',
        'I have already come;',
        "Tis grace hath brought me safe thus far,",
        'And grace will lead me home.',
      ]),
      Stanza([
        'When we ve been there ten thousand years,',
        'Bright shining as the sun,',
        "We've no less days to sing God's praise",
        'Than when we first begun.',
      ]),
    ],
  ),
  Hymn(
    num: 8,
    title: 'Holy, Holy, Holy',
    category: 'Praise & Worship',
    meter: '11.12.12.10.',
    author: 'Reginald Heber (1826)',
    tune: 'NICAEA',
    scripture: 'Rev. 4:8',
    stanzas: [
      Stanza([
        'Holy, holy, holy! Lord God Almighty!',
        'Early in the morning our song shall rise to Thee;',
        'Holy, holy, holy, merciful and mighty!',
        'God in three Persons, blessed Trinity!',
      ]),
      Stanza([
        'Holy, holy, holy! though the darkness hide Thee,',
        'Though the eye of sinful man Thy glory may not see,',
        'Only Thou art holy; there is none beside Thee,',
        'Perfect in power, in love, and purity.',
      ]),
    ],
  ),
  Hymn(
    num: 9,
    title: 'Great Is Thy Faithfulness',
    category: 'Trust & Comfort',
    author: 'Thomas Chisholm (1923)',
    tune: 'FAITHFULNESS',
    scripture: 'Lam. 3:22-23',
    stanzas: [
      Stanza([
        'Great is Thy faithfulness, O God my Father!',
        'There is no shadow of turning with Thee;',
        'Thou changest not, Thy compassions, they fail not;',
        'As Thou hast been Thou for ever wilt be.',
      ]),
      Stanza([
        'Summer and winter, and springtime and harvest,',
        'Sun, moon and stars in their courses above,',
        'Join with all nature in manifold witness',
        'To Thy great faithfulness, mercy and love.',
      ]),
      Stanza([
        'Pardon for sin and a peace that endureth,',
        'Thine own dear presence to cheer and to guide;',
        'Strength for today and bright hope for tomorrow,',
        'Blessings all mine, with ten thousand beside!',
      ]),
      Stanza([
        'Great is Thy faithfulness! Great is Thy faithfulness!',
        'Morning by morning new mercies I see;',
        'All I have needed Thy hand hath provided,',
        'Great is Thy faithfulness, Lord, unto me!',
      ]),
    ],
  ),
  Hymn(
    num: 10,
    title: 'Blessed Assurance',
    category: 'Salvation',
    meter: '9.10.9.9. D.',
    author: 'Fanny J. Crosby (1873)',
    tune: 'ASSURANCE',
    scripture: '1 John 3:1',
    stanzas: [
      Stanza([
        'Blessed assurance, Jesus is mine!',
        'O what a foretaste of glory divine!',
        'Heir of salvation, purchase of God,',
        'Born of His Spirit, washed in His blood.',
      ]),
      Stanza([
        'Perfect submission, perfect delight,',
        'Visions of rapture now burst on my sight;',
        'Angels descending, bring from above',
        'Echoes of mercy, whispers of love.',
      ]),
      Stanza([
        'Perfect submission, all is at rest,',
        'I in my Saviour am happy and blest,',
        'Watching and waiting, looking above,',
        'Filled with His goodness, lost in His love.',
      ]),
    ],
  ),
  Hymn(
    num: 11,
    title: 'How Great Thou Art',
    category: 'Praise & Worship',
    author: 'Stuart K. Hine',
    scripture: 'Ps. 8',
    stanzas: [
      Stanza([
        'O Lord my God, when I in awesome wonder',
        'Consider all the worlds Thy hands have made,',
        'I see the stars, I hear the rolling thunder,',
        'Thy power throughout the universe displayed.',
      ]),
      Stanza([
        'When through the woods and forest glades I wander',
        'And hear the birds sing sweetly in the trees;',
        'When I look down from lofty mountain grandeur',
        'And hear the brook and feel the gentle breeze.',
      ]),
      Stanza([
        'And when I think that God, His Son not sparing,',
        'Sent Him to die, I scarce can take it in,',
        'That on the cross, my burden gladly bearing,',
        'He bled and died to take away my sin.',
      ]),
    ],
  ),
  Hymn(
    num: 12,
    title: 'Rock of Ages',
    category: 'Salvation',
    meter: '7.7.7.7.7.7.',
    author: 'Augustus M. Toplady (1774)',
    tune: 'TOPLADY',
    scripture: 'Zech. 13:1',
    stanzas: [
      Stanza([
        'Rock of Ages, cleft for me,',
        'Let me hide myself in Thee;',
        'Let the water and the blood,',
        'From Thy riven side which flowed,',
        'Be of sin the double cure,',
        'Cleanse me from its guilt and power.',
      ]),
      Stanza([
        'Could my tears for ever flow,',
        'Could my zeal no languor know,',
        'These for sin could not atone;',
        'Thou must save, and Thou alone;',
        'In my hand no price I bring;',
        'Simply to Thy cross I cling.',
      ]),
    ],
  ),
  Hymn(
    num: 13,
    title: 'When I Survey the Wondrous Cross',
    category: 'Salvation',
    meter: 'L.M.',
    author: 'Isaac Watts (1707)',
    tune: 'HAMBURG',
    scripture: 'Gal. 6:14',
    stanzas: [
      Stanza([
        'When I survey the wondrous cross',
        'On which the Prince of Glory died,',
        'My richest gain I count but loss,',
        'And pour contempt on all my pride.',
      ]),
      Stanza([
        'Forbid it, Lord, that I should boast,',
        'Save in the death of Christ my God;',
        'All the vain things that charm me most,',
        'I sacrifice them to His blood.',
      ]),
    ],
  ),
  Hymn(
    num: 14,
    title: 'Blessed Be the Tie That Binds',
    category: 'Fellowship',
    meter: 'S.M.',
    author: 'John Fawcett (1782)',
    tune: 'DENNIS',
    scripture: '1 John 1:7',
    stanzas: [
      Stanza([
        'Blessed be the tie that binds',
        'Our hearts in Christian love;',
        'The fellowship of kindred minds',
        'Is like to that above.',
      ]),
      Stanza([
        'Before our Father s throne',
        'We pour our ardent prayers;',
        'Our fears, our hopes, our aims are one,',
        'Our comforts and our cares.',
      ]),
    ],
  ),
  Hymn(
    num: 15,
    title: 'Sweet Hour of Prayer',
    category: 'Prayer',
    meter: 'L.M.D.',
    author: 'William W. Walford (1842)',
    tune: 'SWEET HOUR',
    scripture: 'Matt. 6:6',
    stanzas: [
      Stanza([
        'Sweet hour of prayer! sweet hour of prayer!',
        'That calls me from a world of care,',
        'And bids me at my Father s throne',
        'Make all my wants and wishes known;',
        'In seasons of distress and grief,',
        'My soul has often found relief,',
        'And oft escaped the tempter s snare',
        'By thy return, sweet hour of prayer!',
      ]),
    ],
  ),
  Hymn(
    num: 16,
    title: 'Standing on the Promises',
    category: 'Trust & Comfort',
    author: 'R. Kelso Carter (1886)',
    tune: 'PROMISES',
    scripture: '2 Cor. 1:20',
    stanzas: [
      Stanza([
        'Standing on the promises of Christ my King,',
        'Through eternal ages let His praises ring;',
        'Glory in the highest, I will shout and sing,',
        'Standing on the promises of God.',
      ]),
      Stanza([
        'Standing, standing,',
        'Standing on the promises of God my Saviour;',
        'Standing, standing,',
        "I'm standing on the promises of God.",
      ], isChorus: true),
    ],
  ),
  Hymn(
    num: 17,
    title: 'Nearer, My God, to Thee',
    category: 'Trust & Comfort',
    meter: '6.4.6.4.6.6.4.',
    author: 'Sarah F. Adams (1841)',
    tune: 'BETHANY',
    scripture: 'Gen. 28:11-12',
    stanzas: [
      Stanza([
        'Nearer, my God, to Thee, nearer to Thee!',
        'Even though it be a cross that raiseth me;',
        'Still all my song shall be, nearer, my God, to Thee,',
        'Nearer, my God, to Thee, nearer to Thee!',
      ]),
      Stanza([
        'There let the way appear steps unto heaven;',
        'All that Thou sendest me in mercy given;',
        'Angels to beckon me nearer, my God, to Thee,',
        'Nearer, my God, to Thee, nearer to Thee!',
      ]),
    ],
  ),
  Hymn(
    num: 18,
    title: 'It Is Well with My Soul',
    category: 'Trust & Comfort',
    author: 'Horatio G. Spafford (1873)',
    tune: 'VILLE DU HAVRE',
    scripture: 'Rom. 8:28',
    stanzas: [
      Stanza([
        'When peace like a river attendeth my way,',
        'When sorrows like sea billows roll;',
        'Whatever my lot, Thou hast taught me to say,',
        'It is well, it is well with my soul.',
      ]),
      Stanza([
        'It is well with my soul,',
        'It is well, it is well with my soul.',
      ]),
    ],
  ),
  Hymn(
    num: 19,
    title: 'The Old Rugged Cross',
    category: 'Salvation',
    author: 'George Bennard (1913)',
    stanzas: [
      Stanza([
        'On a hill far away stood an old rugged cross,',
        'The emblem of suffering and shame;',
        'And I love that old cross where the dearest and best',
        'For a world of lost sinners was slain.',
      ]),
      Stanza([
        "So I'll cherish the old rugged cross,",
        'Till my trophies at last I lay down;',
        'I will cling to the old rugged cross,',
        'And exchange it some day for a crown.',
      ]),
    ],
  ),
  Hymn(
    num: 20,
    title: 'To God Be the Glory',
    category: 'Praise & Worship',
    author: 'Fanny J. Crosby (1875)',
    tune: 'TO GOD BE THE GLORY',
    scripture: '1 Cor. 10:31',
    stanzas: [
      Stanza([
        'To God be the glory, great things He hath done!',
        'So loved He the world that He gave us His Son,',
        'Who yielded His life an atonement for sin,',
        'And opened the life gate that all may go in.',
      ]),
      Stanza([
        'Praise the Lord, praise the Lord,',
        'Let the earth hear His voice!',
        'Praise the Lord, praise the Lord,',
        'Let the people rejoice!',
      ]),
    ],
  ),
  Hymn(
    num: 21,
    title: 'Faith of Our Fathers',
    category: 'Heritage & Pilgrimage',
    meter: 'L.M.',
    author: 'Frederick W. Faber (1849)',
    tune: 'ST. CATHERINE',
    scripture: 'Heb. 11:2',
    stanzas: [
      Stanza([
        'Faith of our fathers, living still,',
        'In spite of dungeon, fire, and sword;',
        'O how our hearts beat high with joy',
        'Whene er we hear that glorious word!',
      ]),
      Stanza([
        'Faith of our fathers! holy faith!',
        'We will be true to thee till death.',
      ]),
    ],
  ),
  Hymn(
    num: 22,
    title: 'Lead On, O King Eternal',
    category: 'Heritage & Pilgrimage',
    author: 'Ernest W. Shurtleff (1887)',
    tune: 'LANCASHIRE',
    stanzas: [
      Stanza([
        'Lead on, O King eternal,',
        'The day of march has come;',
        'Henceforth in fields of conquest',
        'Thy tents shall be our home;',
        'Through days of preparation',
        'Thy grace has made us strong;',
        'And now, O King eternal,',
        'We lift our battle song.',
      ]),
    ],
  ),
  Hymn(
    num: 23,
    title: 'Safe in the Arms of Jesus',
    category: 'Trust & Comfort',
    meter: '7.6.7.6. D.',
    author: 'Fanny J. Crosby (1868)',
    tune: 'SAFE IN THE ARMS',
    stanzas: [
      Stanza([
        'Safe in the arms of Jesus,',
        'Safe on His gentle breast,',
        'There by His love o er shadowed,',
        'Sweetly my soul shall rest.',
      ]),
    ],
  ),
  Hymn(
    num: 24,
    title: "The Church's One Foundation",
    category: 'Church',
    meter: '7.6.7.6. D.',
    author: 'Samuel J. Stone (1866)',
    tune: 'AURELIA',
    scripture: 'Eph. 2:20',
    stanzas: [
      Stanza([
        "The Church's one foundation",
        'Is Jesus Christ her Lord;',
        'She is His new creation',
        'By water and the Word.',
      ]),
    ],
  ),
  Hymn(
    num: 25,
    title: 'At the Cross',
    category: 'Salvation',
    author: 'Isaac Watts; chorus by Ralph E. Hudson',
    tune: 'AT THE CROSS',
    scripture: 'Gal. 6:14',
    stanzas: [
      Stanza([
        'Alas! and did my Saviour bleed?',
        'And did my Sovereign die?',
        'Would He devote that sacred head',
        'For such a worm as I?',
      ]),
      Stanza([
        'At the cross, at the cross where I first saw the light,',
        'And the burden of my heart rolled away,',
        'It was there by faith I received my sight,',
        'And now I am happy all the day.',
      ]),
    ],
  ),
  Hymn(
    num: 26,
    title: 'Sweet Is the Promise',
    category: 'Trust & Comfort',
    author: 'Fanny J. Crosby',
    stanzas: [
      Stanza([
        'Sweet is the promise, "I will not forget thee,"',
        'Nothing can harm me, nothing can move;',
        'Sweet is the promise, "I will not forget thee,"',
        'Child of My love, My constant care.',
      ]),
    ],
  ),
];