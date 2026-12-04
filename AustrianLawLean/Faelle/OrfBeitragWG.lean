import AustrianLawLean.MeldeG.Meldepflicht
import AustrianLawLean.ORFBeitrG.Beitragspflicht
import AustrianLawLean.ORFBeitrG.Befreiung
import AustrianLawLean.ORFBeitrG.Verfahren
import AustrianLawLean.BgldKFBG.Kulturfoerderungsbeitrag
import AustrianLawLean.Rundfunkabgabe

/-!
# Fall 7.6: Die WG in Eisenstadt und der ORF-Beitrag

## Sachverhalt

Mara (24) studiert in Eisenstadt und bezieht Studienbeihilfe. Seit 20. September 2026 wohnt sie dort in
einer Wohngemeinschaft mit Jonas (22), der halbtags arbeitet. Bei ihren Eltern in Wien hat sie ein Zimmer,
das sie in den Ferien nutzt; den Mittelpunkt ihrer Lebensbeziehungen hat sie in Eisenstadt, und sie hat dort
am 20. September ihren Hauptwohnsitz angemeldet. Auch Jonas hat in der WG seinen Hauptwohnsitz. Zusammen
haben die beiden ein Haushaltsnettoeinkommen von 1 400 Euro im Monat; die Wohnung gehört Jonas' Onkel und
wird ihnen unentgeltlich überlassen. Die Zahlungsaufforderung der ORF-Beitrags Service GmbH wurde ihnen am
1. Dezember zugestellt; sie zahlen am 16. Dezember.

Wer muss den ORF-Beitrag zahlen, und wie oft? Was kommt im Burgenland dazu? Können die beiden befreit
werden, und was ändert sich, wenn ihr Haushaltsnettoeinkommen 1 700 Euro beträgt, jetzt und ab 2028? Ab
wann zahlen sie, und war die Zahlung rechtzeitig? Und Jonas' Onkel Walter, ein Tischler mit Betriebsstätten
in Eisenstadt und in Wiener Neustadt (je 1,6 Millionen Euro Arbeitslöhne im Vorjahr)?

## Was der Fall zeigt

Ein Alltagsfall berührt vier Bereiche: Meldewesen (Hauptwohnsitz nach § 1 Abs 7 MeldeG, Modul
`MeldeG/Meldepflicht`), ORF-Beitrag (§§ 3, 4, 5, 8, 17 ORFBeitrG), Landesabgabe (Burgenländischer
Kulturförderungsbeitrag) und Kommunalsteuer (Betriebsstätten, Arbeitslöhne).

* **Hauptwohnsitz im ZMR entscheidet (`mara_hauptwohnsitz`):** Von zwei Wohnsitzen mit Mittelpunkt der
  Lebensbeziehungen ist der mit dem überwiegenden Naheverhältnis der Hauptwohnsitz; der ORF-Beitrag knüpft
  an den im ZMR eingetragenen Hauptwohnsitz an (§ 2 Z 1 ORFBeitrG).
* **Ein Beitrag für die WG (`wg_zahlt_einmal`):** Mara und Jonas sind Gesamtschuldner, der Beitrag von
  15,30 Euro fällt je Adresse nur einmal an; im Burgenland kommen 4,60 Euro Kulturförderungsbeitrag dazu, zusammen
  19,90 Euro im Monat.
* **Befreiung gilt für den Haushalt (`wg_befreit`):** Mit Studienbeihilfe (Z 6) und einem Haushaltsnettoeinkommen
  von 1 400 Euro unter der Grenze von 1 465,39 Euro wird Mara auf Antrag befreit; die Befreiung erstreckt sich
  auf Jonas (§ 5 Abs 6), und auch der Kulturförderungsbeitrag entfällt (§ 2 Abs 2 KFBG).
* **Wohnaufwand und Fassung (`wg_wohnaufwand`):** Mit 1 700 Euro liegt der Haushalt über der Grenze. Bis
  31. 12. 2027 zählt eine Pauschale von 500 Euro als Wohnaufwand (1 200 Euro, befreit). Ab 1. 1. 2028 zählt
  ohne Mietverhältnis nach MRG oder WGG nur 140 Euro (1 560 Euro, nicht befreit); mit einer Miete von 520 Euro
  wäre es wieder 1 180 Euro (befreit).
* **Beginn und Fristen (`wg_beginn_und_frist`):** Angemeldet im September, zahlen die beiden ab Oktober; die
  Zahlung am 16. Dezember kommt einen Tag nach der Frist von 14 Tagen, so dass ein Säumniszuschlag
  von bis zu 10 % in Betracht kommt (die Vorschreibung ist Ermessen der Gesellschaft).
* **Zwei Fassungen für den Betrieb (`walter_betrieb`):** Walters zwei Betriebsstätten (je 1,6 Millionen Euro)
  kosten bis 31. 12. 2027 sieben Beiträge im Monat (Summe 3,2 Millionen Euro: Stufe 3), ab 1. 1. 2028 nur zwei
  (je Gemeinde ein Beitrag). Der Kulturförderungsbeitrag trifft nur den Anteil des Burgenlands.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
ORFBeitrG § 2 (`NOR40255568`), § 3 (`NOR40271872`), § 4 (`NOR40271873`, ab 2028 `NOR40271874`), § 5
(`NOR40271875`, ab 2028 `NOR40271876`), § 8 (`NOR40271877`), § 12 (`NOR40271882`), § 17 (`NOR40271884`);
ORF-G § 31 Abs 19 (`NOR40277103`); Bgld. KFBG 2024 §§ 1 bis 3 (`LBG40026007`, `LBG40026008`,
`LBG40029592`); MeldeG § 1 (`NOR40247577`).

## Nicht modelliert

* Ob das Haushaltsnettoeinkommen von 1 400 Euro dem Begriff des § 5 TDBG 2012 entspricht, und ob die
  Studienbeihilfe tatsächlich bezogen wird (Eingabewerte).
* Die Rundung der Aufteilung der bundesweiten ORF-Beiträge auf die Länder über den Ausgleich nach § 3
  Abs 2 Z 2 lit b und c KFBG hinaus, Walters Kommunalsteuer im Einzelnen und die Frage, ob die Betriebsstätten
  im Vorjahr überhaupt Kommunalsteuer entrichten mussten (angenommen: ja).
* Das Beitragsjahr 2027 für die Fassung des § 5 (die Fassungsgrenze liegt zwischen 31. 12. 2027 und
  1. 1. 2028), Beschwerde und Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.OrfBeitragWG

open MeldeG.Meldepflicht ORFBeitrG BgldKFBG Rundfunkabgabe Grundlagen

/-- Maras Wohnsitze: 1 = Zimmer in Wien (Mittelpunkt, aber geringeres Naheverhältnis), 2 = WG in
    Eisenstadt (überwiegend). -/
def maraWohnsitze : List Wohnsitz :=
  [{ id := 1, mittelpunkt := true, naheverhaeltnis := 3 },
   { id := 2, mittelpunkt := true, naheverhaeltnis := 8 }]

/-- Die Adresse der WG: Mara (24) und Jonas (22), beide mit Hauptwohnsitz. -/
def wg : Beitragspflicht.Adresse := { personen := [{ alter := 24 }, { alter := 22 }] }

/-- Teil 1: Der Hauptwohnsitz ist Eisenstadt. -/
theorem mara_hauptwohnsitz : hauptwohnsitz maraWohnsitze = .eindeutig 2 := by decide

/-- Teil 2: Die WG zahlt den ORF-Beitrag einmal (15,30 Euro), dazu 4,60 Euro Kulturförderungsbeitrag im
    Burgenland, zusammen 19,90 Euro im Monat. Es gibt zwei Beitragsschuldner. -/
theorem wg_zahlt_einmal :
    Beitragspflicht.privatMonat wg = 1530 ∧ (Beitragspflicht.schuldner wg).length = 2 ∧
    landesabgabePrivatMonat .burgenland (Beitragspflicht.privatMonat wg) = some 460 ∧
    gesamtPrivatMonat .burgenland (Beitragspflicht.privatMonat wg) = some 1990 ∧
    12 * 1990 = 23880 := by
  decide

/-- Der Richtsatz für Alleinstehende 2026 (Parameter). -/
def richtsatz : Nat := Befreiung.richtsatz2026

/-- Teil 3: Befreiung auf Antrag wegen der Studienbeihilfe bei 1 400 Euro Haushaltsnettoeinkommen; sie
    erstreckt sich auf Jonas (Abs 6); der Kulturförderungsbeitrag entfällt, weil der ORF-Beitrag entfällt. -/
theorem wg_befreit :
    Befreiung.pruefen .bis2027 richtsatz 140000 none true (some .studienbeihilfe) = .befreit ∧
    Befreiung.erstrecktSich true true = true ∧
    landesabgabePrivatMonat .burgenland 0 = some 0 := by
  decide

/-- Teil 4: Bei 1 700 Euro: bis 2027 mit der Pauschale befreit, ab 2028 ohne Mietverhältnis nicht, mit
    Miete von 520 Euro wieder ja. -/
theorem wg_wohnaufwand :
    Befreiung.pruefen .bis2027 richtsatz 170000 none true (some .studienbeihilfe) = .befreit ∧
    Befreiung.pruefen .ab2028 richtsatz 170000 none true (some .studienbeihilfe) = .einkommenZuHoch ∧
    Befreiung.pruefen .ab2028 richtsatz 170000 (some 52000) true (some .studienbeihilfe) = .befreit := by
  decide

/-- Teil 5: Angemeldet im September 2026 (Monat 9), zahlen sie ab Oktober (Monat 10), nicht schon im
    September. Die Zahlung am 16. Dezember ist 15 Tage nach der Zustellung am 1. Dezember: zu spät. Der
    mögliche Säumniszuschlag bei einem Beitrag für die drei Monate Oktober bis Dezember (45,90 Euro) ist
    höchstens 4,59 Euro. -/
theorem wg_beginn_und_frist :
    Beitragspflicht.zahltImMonat 9 none 9 = false ∧ Beitragspflicht.zahltImMonat 9 none 10 = true ∧
    Verfahren.zahlungRechtzeitig 15 = false ∧
    Verfahren.hoechstSaeumniszuschlag (3 * Beitragspflicht.beitragMonat) = 459 := by
  decide

/-- Walters Betriebsstätten in Eisenstadt und Wiener Neustadt: je 1,6 Millionen Euro Arbeitslöhne. -/
def walterLoehne : List Nat := [160000000, 160000000]

/-- Teil 6: Walter zahlt bis 31. 12. 2027 sieben Beiträge im Monat (107,10 Euro), ab 1. 1. 2028 zwei
    (30,60 Euro). Beitragsjahr 2026 (Fassung bundesweit) und 2028 (je Gemeinde) nach `fassungFuer`. Der
    Kulturförderungsbeitrag trifft nur den Anteil des Burgenlands: bei gleichen Löhnen in beiden Ländern
    vier der sieben Beiträge (3,5 kaufmännisch gerundet), 61,20 Euro, davon 30 % gerundet 18,40 Euro. -/
theorem walter_betrieb :
    Beitragspflicht.fassungFuer 2026 = .bundesweit ∧ Beitragspflicht.fassungFuer 2028 = .jeGemeinde ∧
    Beitragspflicht.betriebMonat .bundesweit walterLoehne false = 10710 ∧
    Beitragspflicht.betriebMonat .jeGemeinde walterLoehne false = 3060 ∧
    Kulturfoerderungsbeitrag.anteilBurgenland 7 160000000 320000000 = 4 ∧
    Kulturfoerderungsbeitrag.betriebMonat 4 = 1840 := by
  decide

end AustrianLawLean.Faelle.OrfBeitragWG
