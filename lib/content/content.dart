class Activity {
  final String title, skill, prompt;
  final List<String> options;
  final int answer;
  const Activity(this.title, this.skill, this.prompt, this.options, this.answer);
}

const kotiActivities = <Activity>[
  Activity('Listen & Touch','Finnish listening','Kuuntele: kosketa ovea.', ['🛋️','🚪','🛏️'], 1),
  Activity('Listen & Colour','Listening + colours','Kuuntele: väritä pallo punaiseksi.', ['🔵','🔴','🟢'], 1),
  Activity('Listen & Draw','Listening + memory','Kuuntele: piirrä aurinko talon yläpuolelle.', ['☀️','🌧️','🌙'], 0),
  Activity('Story & Questions','Listening comprehension','Äiti tulee kotiin. Hän ottaa kengät pois. Mitä äiti tekee?', ['Syö','Riisuu kengät','Nukkuu'], 1),
  Activity('Pattern','Pattern recognition','Mikä tulee seuraavaksi?', ['🔺','🟢','🔺'], 2),
  Activity('Counting','Counting','Kuinka monta tähteä tarvitaan, jotta niitä on 7?', ['2','4','7'], 2),
  Activity('Smallest / Largest','Comparison','Valitse pienin numero.', ['13','4','19','2'], 3),
  Activity('Missing Number','Number sequence','Mikä numero puuttuu? 2, 3, __, 5, 6, __, 8', ['1','4','7'], 1),
  Activity('Rhyme','Rhyming','Mikä sana rimmaa sanan "mat" kanssa?', ['cat','dog','sun'], 0),
  Activity('First Sound','Phonological awareness','Mikä on sanan "koti" ensimmäinen äänne?', ['K','M','T'], 0),
  Activity('Odd One Out','Categorisation','Mikä ei kuulu joukkoon?', ['🛏️','🛋️','🍎'], 2),
  Activity('Finnish Speaking','Speaking','Sano suomeksi: "This is my home."', ['Tämä on minun kotini.','Minä olen koulussa.','Tämä on koira.'], 0),
];

const worlds = ['koti / home','koulu / school','ruoka / food','vaatteet / clothes','eläimet / animals','leikit / play','sää / weather','perhe / family','puisto / park'];
