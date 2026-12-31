import AustrianLawLean.MSchG.Mutterschutz
import AustrianLawLean.VKG.Karenz
import AustrianLawLean.KBGG.Kinderbetreuungsgeld
import AustrianLawLean.FLAG.Familienbeihilfe
import AustrianLawLean.EStG.Absetzbetraege

/-!
# Fall 1.1: Ein Kind kommt

## Sachverhalt

Anna und Ben sind verheiratet und leben mit dem gemeinsamen Haushalt in Wien. Anna arbeitet seit vier
Jahren als Angestellte (40 Wochenstunden) in einem Betrieb mit 80 Dienstnehmern; Ben ist ebenfalls
angestellt. Ihre Tochter Lena wird am 1. Oktober 2026 geboren (Normalgeburt, zum errechneten Termin).
Die Familie plant: Anna bleibt zunächst zu Hause, Ben soll später in Karenz gehen, am liebsten bis Lena
zwei Jahre alt ist. Im siebten Schwangerschaftsmonat kündigt der Arbeitgeber Annas Dienstverhältnis,
obwohl er von der Schwangerschaft weiß. Anna und Ben wollen wissen: Ist die Kündigung wirksam? Wie
teilen wir Karenz und Kinderbetreuungsgeld auf, und was bringt der Partnerschaftsbonus? Wann lohnt sich
das einkommensabhängige Kinderbetreuungsgeld gegenüber dem Konto? Wie viel Familienbeihilfe gibt es,
und was bringt der Familienbonus Plus für 2026?

## Was der Fall zeigt

Vier Gesetze (MSchG, VKG, KBGG, FLAG) und das Einkommensteuergesetz greifen ineinander.
* **Kündigung (`anna_kuendigung`):** Wegen der bekannten Schwangerschaft ist die Kündigung ohne vorherige
  Zustimmung des Gerichts rechtsunwirksam (§ 10 Abs 1 und 6 MSchG); wusste der Arbeitgeber nichts, rettet
  die Bekanntgabe binnen fünf Arbeitstagen (Abs 2). Die Schutzfrist vor und nach der Geburt beträgt
  zusammen 16 Wochen, bei früherer Geburt wie bei Geburt zum Termin; kommt das Kind später, verlängert
  sich die Frist davor, und die Gesamtfrist ist entsprechend länger (zwei Wochen später: 18 Wochen).
* **Karenzteilung (`karenzteilung`):** Anna in Karenz vom 3. bis 12. Lebensmonat (zehn Monate), Ben vom
  13. bis 24. (zwölf Monate) ist ein zulässiger Plan: zwei Teile, jeder mindestens zwei Monate, Ende im
  24. Lebensmonat. Allein könnte Anna nur bis zum 22. Lebensmonat in Karenz bleiben.
* **Kinderbetreuungsgeld, Konto (`kontomodell`):** Mit 365 gewählten Tagen (41,14 Euro täglich) und einem
  Bezug von 250 Tagen (Anna) und 206 Tagen (Ben), zusammen 456 Tage, bekommt die Familie rund 18 760
  Euro (456 mal 41,14 Euro, ohne Ruhen), dazu den **Partnerschaftsbonus**: 500 Euro je Elternteil, weil
  beide mindestens 124 Tage und Ben 45 % bezieht.
* **Variante: einkommensabhängig (`variante_einkommensabhaengig`):** Mit 80 % des Wochengeld-Tagsatzes
  (Anna 70 Euro, also 56 Euro; Ben fiktiv 90 Euro, also 72 Euro) bringen 235 plus 191 Tage (426 Tage,
  Ben 45 %) rund 26 912 Euro, deutlich mehr als das Konto. Das einkommensabhängige Modell liefert nie
  weniger als 41,14 Euro am Tag (`eae_nie_weniger_als_konto`), dafür ist die Dauer kürzer (365 mit Partner
  426 statt 851 mit Partner 1063 Tage), und die Zuverdienstgrenze liegt bei 8 600 Euro statt 18 000
  (`zuverdienst_konto_groesser`).
* **Familienbeihilfe (`familienbeihilfe_lena`):** Für Lena gibt es 138,40 Euro im Monat (Kind unter drei
  Jahren), von Oktober bis Dezember 2026 zusammen 415,20 Euro.
* **Familienbonus Plus (`familienbonus_lena`):** Für die drei Monate 2026 stehen 500,04 Euro Familienbonus
  Plus zu (3 mal 166,68 Euro); verdient Anna wegen der Karenz wenig, kann Ben ihn ganz nehmen, sonst
  teilen die Eltern 50 zu 50 (je 250,02 Euro). Ab 2027 bleiben für ein Kind unter vier Jahren beide
  Möglichkeiten zulässig.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
MSchG §§ 3 (`NOR40262510`), 5 (`NOR40057689`), 10 (`NOR40178133`), 15 (`NOR40255811`), 15a
(`NOR40255812`); VKG §§ 2 (`NOR40255823`), 3 (`NOR40255824`); KBGG §§ 2 (`NOR40280960`), 3
(`NOR40269655`), 5 (`NOR40182277`), 5b (`NOR40255886`), 6 (`NOR40272467`), 24 (`NOR40268783`), 24a
(`NOR40269656`), 24b (`NOR40182289`), 24d (`NOR40269657`); FLAG §§ 2 (`NOR40280887`), 8 (`NOR40269646`);
EStG § 33 Abs 3a (Familienbonus Plus, in `EStG.Absetzbetraege`).

## Nicht modelliert

* Dass Annas Wochengeld in den acht Wochen nach der Geburt das Kinderbetreuungsgeld ruhen lässt (§ 6
  KBGG; `ausgezahltBeiWochengeld`), wird im Modul gezeigt, die Zahl der dabei verbrauchten Tage hier nicht;
  die Beträge im Fall gelten daher für die genannten Bezugstage ohne Ruhen.
* Wochengeld selbst, Höhe der Steuer und tatsächliche Wirkung des Familienbonus Plus (ein Absetzbetrag,
  der nur bei Steuerpflicht wirkt), Kinderabsetzbetrag, Eltern-Kind-Pass (Abzug von 1 300 Euro je Elternteil
  bei fehlendem Nachweis), der Anspruch nach § 2a FLAG bei mehreren Anspruchsberechtigten im selben
  Haushalt, Meldefristen der Karenz, Elternteilzeit (hier nicht gewählt) und der Kündigungsschutz bei und
  nach der Karenz (§ 15 Abs 4 MSchG, § 7 VKG).
* Anzahl der Tage im Ruhen oder Wechsel genau (die Tage 250 und 206 sind ein Beispiel); die jährliche
  Anpassung der Beträge nach § 108f ASVG ab 2027.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 1.1: MSchG, VKG, KBGG, FLAG, Familienbonus Plus (§ 33 Abs 3a EStG) | `anna_kuendigung`, `karenzteilung`, `kontomodell`, `variante_einkommensabhaengig`, `familienbonus_lena`

namespace AustrianLawLean.Faelle.EinKindKommt

open MSchG.Mutterschutz VKG.Karenz KBGG.Kinderbetreuungsgeld FLAG.Familienbeihilfe
open EStG.Absetzbetraege (Aufteilung fbpAnteilViertelCent aufteilungZulaessig2026 aufteilungZulaessig2027)

/-- Teil 1: Der Arbeitgeber kennt die Schwangerschaft: Die Kündigung im siebten Schwangerschaftsmonat
    ist ohne gerichtliche Zustimmung rechtsunwirksam, mit Zustimmung wirksam. Hätte er nichts gewusst,
    aber Anna meldet binnen fünf Arbeitstagen, ist sie ebenso unwirksam; ohne Meldung wäre sie wirksam.
    Fünf Monate nach der Geburt gäbe es keinen Sonderschutz nach § 10 mehr. Bei einer normalen Geburt
    ergeben die Schutzfristen vor und nach der Geburt zusammen 16 Wochen (hier: Geburt zwei Wochen
    früher: sechs plus zehn; käme das Kind zwei Wochen später, wären es 10 plus 8, zusammen 18). -/
theorem anna_kuendigung :
    kuendigung .schwanger true false false = .rechtsunwirksam ∧
    kuendigung .schwanger true false true = .wirksamMitGerichtszustimmung ∧
    kuendigung .schwanger false true false = .rechtsunwirksam ∧
    kuendigung .schwanger false false false = .wirksamOhneKenntnis ∧
    kuendigung (.nachEntbindung 5) true false false = .keinSonderschutz ∧
    beschaeftigungsverbotVorGeburt 8 false = true ∧
    schutzfristNachWochen false 0 = 8 ∧
    fristVorWochen 2 + schutzfristNachWochen false 2 = 16 ∧
    fristVorWochenSpaeter 2 + schutzfristNachWochen false 0 = 18 := by
  decide

/-- Der Karenzplan der Eltern: Beginn nach zwei Lebensmonaten (Schutzfrist von acht Wochen), Anna zehn
    Monate, Ben zwölf Monate. -/
def plan : Plan := ⟨.mutter, 2, [10, 12], false, false⟩

/-- Teil 2: Der Plan ist zulässig und endet im 24. Lebensmonat. Anna allein könnte höchstens zwanzig Monate
    (bis zum 22. Lebensmonat) bleiben; 21 Monate sind zu lang. Mit gleichzeitiger Karenz im Wechselmonat
    (ein Monat) ist [10, 12] ebenfalls zulässig (Ende 23); ohne Wechsel ist sie nicht zulässig. -/
theorem karenzteilung :
    pruefung 2 plan = .zulaessig ∧ plan.ende = 24 ∧
    pruefung 2 ⟨.mutter, 2, [20], false, false⟩ = .zulaessig ∧
    pruefung 2 ⟨.mutter, 2, [21], false, false⟩ = .zuLang ∧
    pruefung 2 { plan with ueberlapp := true } = .zulaessig ∧
    pruefung 2 ⟨.mutter, 2, [10], true, false⟩ = .ueberlappOhneWechsel ∧
    MSchG.Mutterschutz.karenzEndeLebensmonat false true = 24 := by
  decide

/-- Beide Eltern erfüllen die Voraussetzungen (Annas maßgebliche Einkünfte 5 000 Euro, Bens 4 000 Euro im
    Jahr; beide waren die letzten 182 Tage vor der Geburt erwerbstätig). -/
def anna : Voraussetzungen := ⟨true, true, true, 5000, true, false⟩
def ben : Voraussetzungen := ⟨true, true, true, 4000, true, false⟩

/-- Teil 3: Konto mit 365 gewählten Tagen. Anna 250, Ben 206 Tage (zusammen 456 = Höchstdauer mit Partner),
    ein Wechsel, kleinster Block 206 Tage. Beide haben Anspruch, der Plan ist gültig, der
    Partnerschaftsbonus steht beiden zu (Ben bezieht 45 %). Summe der Tagesbeträge: 1 875 984 Cent
    (18 759,84 Euro) plus zweimal 500 Euro. Während Annas Wochengeld ruht der Anspruch in dessen Höhe: bei
    einem Wochengeld von 70 Euro am Tag wird das Konto (41,14 Euro) nicht ausgezahlt. -/
theorem kontomodell :
    pruefung .konto anna = .anspruch ∧ pruefung .konto ben = .anspruch ∧
    kontoDauerGueltig 365 = true ∧
    bezugGueltig 365 ⟨250, 206, 1, 206⟩ = true ∧
    partnerschaftsbonus 250 206 = true ∧
    (250 + 206) * kontoTagesbetragCent 365 = 1875984 ∧
    250 + 206 = kontoMaxMitPartner 365 ∧
    2 * partnerschaftsbonusCent = 100000 ∧
    ausgezahltBeiWochengeld (kontoTagesbetragCent 365) 7000 = 0 := by
  decide

/-- Teil 4 (Variante): Einkommensabhängig, 235 Tage Anna (56 Euro) und 191 Tage Ben (72 Euro), zusammen
    426 Tage. Der Plan ist gültig (426 = Höchstdauer, jeder höchstens 365), der Bonus steht zu (Ben 44,8 %,
    beide mindestens 124 Tage), und der Gesamtbetrag 2 691 200 Cent (26 912 Euro) liegt über dem des
    Kontos (18 759,84 Euro) für die längere Dauer von 456 Tagen. Allerdings liegt Annas Zuverdienstgrenze
    bei 8 600 Euro: mit 12 000 Euro Einkünften würde ihr Geld um 3 400 Euro gekürzt (§ 8a Abs 1), im Konto nicht. -/
theorem variante_einkommensabhaengig :
    pruefung .einkommensabhaengig anna = .anspruch ∧ pruefung .einkommensabhaengig ben = .anspruch ∧
    eaeTagesbetragCent 7000 = 5600 ∧ eaeTagesbetragCent 9000 = 7200 ∧
    235 + 191 = eaeMaxMitPartner ∧ 235 ≤ 365 ∧ 191 ≤ 365 ∧
    partnerschaftsbonus 235 191 = true ∧
    235 * 5600 + 191 * 7200 = 2691200 ∧
    (250 + 206) * kontoTagesbetragCent 365 < 235 * 5600 + 191 * 7200 ∧
    pruefung .einkommensabhaengig { anna with einkuenfteEuro := 12000 } = .gekuerzt 3400 ∧
    pruefung .konto { anna with einkuenfteEuro := 12000 } = .anspruch := by
  decide

/-- Teil 5: Familienbeihilfe für Lena (0 Jahre): 138,40 Euro im Monat, Oktober bis Dezember 2026
    zusammen 415,20 Euro. Anna, zu deren Haushalt Lena gehört, hat den Anspruch (§ 2 Abs 2). Mit einem
    zweiten Kind im Alter von 4 Jahren stiege der Monatsbetrag auf 138,40 + 148,00 + 2 mal 8,60 Euro. -/
theorem familienbeihilfe_lena :
    monatsbetrag [⟨0, false⟩] = 13840 ∧ 3 * monatsbetrag [⟨0, false⟩] = 41520 ∧
    anspruch ⟨0, false⟩ none = .minderjaehrig ∧
    hatAnspruch true false false = true ∧
    monatsbetrag [⟨0, false⟩, ⟨4, false⟩] = 13840 + 14800 + 2 * 860 := by
  decide

/-- Teil 6: Familienbonus Plus 2026 für drei Monate (Oktober bis Dezember), Kind unter 18: 100 % zu Ben
    ergibt 50 004 Cent (500,04 Euro), 50 zu 50 je 25 002 Cent (250,02 Euro). Die Aufteilung 100 zu 0 und
    50 zu 50 ist 2026 zulässig, 75 zu 25 nicht; ab 2027 bleiben für ein Kind unter vier Jahren 100 zu 0
    und 50 zu 50 zulässig (75 zu 25 nicht). -/
theorem familienbonus_lena :
    fbpAnteilViertelCent false 3 .ganz / 4 = 50004 ∧
    fbpAnteilViertelCent false 3 .halb / 4 = 25002 ∧
    aufteilungZulaessig2026 false .ganz .null = true ∧
    aufteilungZulaessig2026 false .halb .halb = true ∧
    aufteilungZulaessig2026 false .dreiViertel .einViertel = false ∧
    aufteilungZulaessig2027 false true .ganz .null = true ∧
    aufteilungZulaessig2027 false true .halb .halb = true ∧
    aufteilungZulaessig2027 false true .dreiViertel .einViertel = false := by
  decide

end AustrianLawLean.Faelle.EinKindKommt
