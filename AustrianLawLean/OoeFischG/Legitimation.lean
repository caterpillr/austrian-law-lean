import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Oö. Fischereigesetz 2020: Fischerlegitimationen (§§ 13 bis 16, 20)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (CC BY 4.0). Oö. Fischereigesetz 2020, Gesetzesnummer
20001078: § 13 (`LOO40021162`), § 14 (`LOO40021163`), § 15 (`LOO40025089`), § 16 (`LOO40021165`), § 20
(`LOO40021169`).

Zitate:
* **§ 13 Abs 2 (Auszug):** „Wer den Fischfang ausübt, hat 1. eine auf ihren bzw. seinen Namen lautende a) gültige
  Jahresfischerkarte (§ 14) samt Einzahlungsnachweis der oö. Jahresfischerkartenabgabe (§ 17) oder b) in
  Oberösterreich gültige, in einem anderen Bundesland oder - bei Personen, die ihren ordentlichen Wohnsitz im
  Ausland haben - im Ausland ausgestellte amtliche Fischerlegitimation mit Lichtbild, sofern sie kein Lichtbild
  aufweist, in Verbindung mit einem gültigen amtlichen Lichtbildausweis jeweils samt Einzahlungsnachweis der
  oö. Jahresfischerkartenabgabe (§ 17) oder c) gültige Gastfischerkarte (§ 16) in Verbindung mit einem gültigen
  amtlichen Lichtbildausweis und 2. die auf ihren bzw. seinen Namen lautende schriftliche Bewilligung (Lizenz)
  der Bewirtschafterin bzw. des Bewirtschafters des betreffenden Fischwassers (§ 18) bei sich zu führen“
* **§ 13 Abs 3:** „Das Erfordernis der schriftlichen Bewilligung (Lizenz) entfällt, wenn die Bewirtschafterin
  bzw. der Bewirtschafter des betreffenden Gewässers den Fischfang ausübt oder der Fischfang in Begleitung der
  Bewirtschafterin bzw. des Bewirtschafters des betreffenden Gewässers ausgeübt wird.“
* **§ 13 Abs 4 Satz 1 und 3:** „Personen, die das 12. Lebensjahr noch nicht vollendet haben, dürfen den
  Fischfang in Begleitung einer volljährigen Aufsichtsperson, die zur Ausübung des Fischfangs berechtigt sein
  muss, ausüben, sofern die Lizenzbestimmungen insgesamt eingehalten werden.“ und „Die Aufsichtsperson ist für
  die Einhaltung der fischereirechtlichen Vorschriften verantwortlich.“
* **§ 13 Abs 6:** „Fischerlegitimationen sind nicht erforderlich, wenn der Fischfang in Aquarien, Zierteichen,
  Angelteichen (§ 2 Z 1) oder Betrieben zur intensiven Aufzucht von Wassertieren, zB zu Zucht- oder
  Speisezwecken, ausgeübt wird.“
* **§ 14 Abs 2:** „Voraussetzung für die Erlangung einer Jahresfischerkarte ist 1. die Vollendung des 12.
  Lebensjahres, 2. der Nachweis der fischereilichen Eignung (§ 20) und 3. die Erklärung der Antragstellerin
  bzw. des Antragstellers, dass kein Verweigerungsgrund im Sinn des § 15 Abs. 1 vorliegt.“
* **§ 15 Abs 1:** „Die Ausstellung der Jahresfischerkarte ist zu verweigern: 1. Personen, die wegen
  schwerwiegender, insbesondere der unter § 48 Abs. 2 Z 6 angeführten Übertretungen dieses Landesgesetzes
  bestraft wurden, für die Dauer von höchstens drei Jahren, gerechnet ab Rechtskraft des letzten
  Strafbescheids; 2. Personen, die auf Grund einer Verurteilung wegen des Verbrechens oder des Vergehens der
  Tierquälerei keine Gewähr für die ordnungsgemäße Ausübung des Fischfangs bieten, für die Dauer von höchstens
  zehn Jahren, es sei denn, dass die Verurteilung der beschränkten Auskunft gemäß § 6 Tilgungsgesetz 1972
  unterliegt.“
* **§ 16 Abs 2 Satz 3 und Abs 3:** „Die Gastfischerkarte gilt im gesamten Bundesland Oberösterreich für die
  Dauer von drei Wochen.“ und „Gastfischerinnen bzw. Gastfischer müssen das 12. Lebensjahr vollendet haben und
  dürfen in einem Kalenderjahr höchstens zwei Gastfischerkarten lösen.“
* **§ 20 Abs 1 bis 3:** „Personen, die die erstmalige Ausstellung einer Jahresfischerkarte beantragen, müssen
  die für die Ausübung des Fischfangs unerlässlichen rechtlichen, theoretischen und praktischen Kenntnisse
  besitzen (fischereiliche Eignung).“ und „Die fischereiliche Eignung ist durch die erfolgreiche Teilnahme an
  einer vom Oö. Landesfischereiverband durchzuführenden Unterweisung mit anschließender Prüfung
  nachzuweisen.“ und „Die fischereiliche Eignung gilt ohne Unterweisung nach Abs. 2 als nachgewiesen: 1. durch
  den ordnungsgemäßen Abschluss einer einschlägigen Berufsausbildung; 2. durch eine einschlägige
  fischereifachliche Hochschulausbildung; 3. durch Nachweis der in einem anderen Bundesland erworbenen
  fischereilichen Eignung, wenn dieser Nachweis im jeweiligen Bundesland die Voraussetzung für die Berechtigung
  zur Ausübung des Fischfangs bildet und gegenseitige Anerkennung zwischen den Bundesländern erfolgt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Oö. Fischereigesetz 2020 §13" --gericht Vwgh`: 0 Treffer. Keine Rechtsprechung
zitiert. Die Anwendung der zivilrechtlichen Altersregel (Lebensjahr vollendet mit Beginn des Geburtstags,
§ 903 Satz 1 ABGB) auf das Mindestalter von 12 Jahren ist eine **Analogie**; ein Rechtssatz dazu liegt nicht vor.

## Befunde

* **Mindestalter 12 (`jahreskarte_ab_zwoelf`):** Die Jahresfischerkarte und die Gastfischerkarte gibt es erst
  mit vollendetem 12. Lebensjahr; im Modell gilt der 12. Geburtstag schon als vollendet (`zwoelfter_geburtstag`).
  Jüngere dürfen in Begleitung einer volljährigen, selbst berechtigten Aufsichtsperson und mit Lizenz
  fischen (§ 13 Abs 4).
* **Höchstens zwei Gastfischerkarten (`dritte_gastkarte_nie`):** Wer im Kalenderjahr schon zwei gelöst hat,
  bekommt keine dritte, egal wie alt er ist.
* **Sperre nie über die Höchstdauer (`sperre_endet_spaetestens`):** Die Verweigerung wegen schwerwiegender
  Übertretungen dauert höchstens drei, die wegen einer Verurteilung wegen Tierquälerei höchstens zehn Jahre
  (`hoechstdauer_tierquaelerei_laenger`); die Dauer innerhalb dieser Grenze bestimmt die Behörde (im Modell ein
  Parameter). Fällt die Verurteilung unter die beschränkte Auskunft, entfällt die Verweigerung wegen Tierquälerei.
* **Ohne Legitimation kein Fischfang (`fischfang_ohne_legitimation_nie_zulaessig`):** Ohne Legitimation und
  ohne Ausnahme (Angelteich, Kind unter 12 in Begleitung) ist der Fischfang nie zulässig.

## Nicht modelliert

* Die Abgabe selbst (Höhe vom Landesfischereirat, § 17), Ausstellung durch den Landesfischereiverband, Duplikat,
  Inhalt der Lizenz (§ 18 Abs 3), Durchführungsverordnung (§ 19), Unterweisung und Prüfung im Einzelnen
  (Verordnung nach § 20 Abs 4), Entzug und Untersagung (§ 15 Abs 2 bis 5), Anerkennung ausländischer
  Legitimationen im Einzelnen.
* Fischfang von Personen mit Beeinträchtigung in Begleitung (§ 13 Abs 5), Anwendung auf Hegefischer und
  Fischereischutzorgane, Jahreskarte der Bewirtschafter (§ 14 Abs 1 Satz 2: Befreiung von der Abgabe).
* Ob ein Verweigerungsgrund vorliegt (Rechtskraft, Schwere der Übertretung), ist Sachverhalt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OoeFischG.Legitimation

open Grundlagen

/-- Mindestalter für Jahresfischerkarte und Gastfischerkarte: § 14 Abs 2 Z 1 und § 16 Abs 3 (12 Jahre). -/
def mindestalter : Nat := 12

/-- § 14 Abs 2 Z 1, § 16 Abs 3: Ist das 12. Lebensjahr am `stichtag` vollendet? Anwendung der Regel
    des § 903 Satz 1 ABGB (Analogie): ab Beginn des 12. Geburtstags. -/
def alterErreicht (geb stichtag : Datum) : Bool := Datum.vollendetAmAnfang geb stichtag mindestalter

/-- Nachweise der fischereilichen Eignung (§ 20 Abs 2 und 3). -/
structure Eignung where
  /-- Unterweisung mit anschließender Prüfung des Landesfischereiverbands (Abs 2). -/
  unterweisungMitPruefung : Bool
  /-- Einschlägige Berufsausbildung (Abs 3 Z 1). -/
  berufsausbildung : Bool
  /-- Einschlägige fischereifachliche Hochschulausbildung (Abs 3 Z 2). -/
  hochschule : Bool
  /-- Eignungsnachweis eines anderen Bundeslandes mit gegenseitiger Anerkennung (Abs 3 Z 3). -/
  anderesBundesland : Bool
  deriving DecidableEq, Repr

/-- § 20 Abs 2 und 3: Die fischereiliche Eignung ist nachgewiesen. -/
def eignungNachgewiesen (e : Eignung) : Bool :=
  e.unterweisungMitPruefung || e.berufsausbildung || e.hochschule || e.anderesBundesland

/-- § 14 Abs 2: Voraussetzungen für die Jahresfischerkarte: Alter (Z 1), Eignung (Z 2) und die Erklärung,
    dass kein Verweigerungsgrund nach § 15 Abs 1 vorliegt (Z 3); `erklaerungOhneGrund` sagt, dass die
    Erklärung abgegeben wird und stimmt. -/
def jahresfischerkarteAusstellbar (geb stichtag : Datum) (e : Eignung) (erklaerungOhneGrund : Bool) : Bool :=
  alterErreicht geb stichtag && eignungNachgewiesen e && erklaerungOhneGrund

/-- § 16 Abs 3: Darf die Person noch eine Gastfischerkarte lösen? Sie muss das 12. Lebensjahr vollendet
    haben und im Kalenderjahr höchstens zwei lösen (`bisherImJahr` schon gelöste). -/
def gastkarteZulaessig (geb stichtag : Datum) (bisherImJahr : Nat) : Bool :=
  alterErreicht geb stichtag && decide (bisherImJahr < 2)

/-- Dauer der Gastfischerkarte in Tagen: § 16 Abs 2 Satz 3 (drei Wochen). -/
def gastkarteTage : Nat := 21

/-- § 16 Abs 2 Satz 3: Ist die Gastfischerkarte `tage` Tage nach der Ausstellung (Ausstellungstag = 0) noch
    gültig? Lesart: der Ausstellungstag zählt als erster Tag der drei Wochen. -/
def gastkarteGueltig (tage : Nat) : Bool := decide (tage < gastkarteTage)

/-- Gründe der Verweigerung der Jahresfischerkarte (§ 15 Abs 1). -/
inductive Grund where
  /-- Z 1: Bestrafung wegen schwerwiegender Übertretungen (insbesondere § 48 Abs 2 Z 6). -/
  | schwerwiegendeUebertretung
  /-- Z 2: Verurteilung wegen Tierquälerei (Verbrechen oder Vergehen). -/
  | tierquaelerei
  deriving DecidableEq, Repr

/-- § 15 Abs 1: Höchstdauer der Verweigerung in Jahren: drei (Z 1) bzw. zehn (Z 2). -/
def hoechstdauer (g : Grund) : Nat :=
  match g with
  | .schwerwiegendeUebertretung => 3
  | .tierquaelerei => 10

/-- § 15 Abs 1: Wirkt die Verweigerung noch? `dauer`: die von der Behörde festgesetzte Dauer in Jahren
    (Ermessen, höchstens die Höchstdauer); `jahre`: Jahre seit Rechtskraft (Z 1) bzw. Fristbeginn (Z 2);
    `beschraenkteAuskunft`: die Verurteilung unterliegt der beschränkten Auskunft nach § 6 Tilgungsgesetz
    1972 (nur für Z 2 relevant). -/
def sperreWirkt (g : Grund) (dauer jahre : Nat) (beschraenkteAuskunft : Bool) : Bool :=
  !(g == .tierquaelerei && beschraenkteAuskunft) && decide (jahre < min dauer (hoechstdauer g))

/-- Die Legitimation, die jemand beim Fischen bei sich hat (§ 13 Abs 2). -/
structure Legitimationen where
  /-- Gültige, auf den Namen lautende Jahresfischerkarte samt Einzahlungsnachweis (Z 1 lit a). -/
  jahreskarte : Bool
  /-- Gültige Legitimation eines anderen Landes oder des Auslands samt Einzahlungsnachweis (Z 1 lit b). -/
  fremdeLegitimation : Bool
  /-- Gültige Gastfischerkarte (Z 1 lit c). -/
  gastkarte : Bool
  /-- Gültiger amtlicher Lichtbildausweis. -/
  lichtbildausweis : Bool
  /-- Auf den Namen lautende Lizenz der Bewirtschafterin bzw. des Bewirtschafters (Z 2). -/
  lizenz : Bool
  deriving DecidableEq, Repr

/-- § 13 Abs 2 Z 1: Die Legitimation genügt (Jahreskarte, fremde Legitimation oder Gastkarte mit
    Lichtbildausweis). -/
def legitimationGenuegt (l : Legitimationen) : Bool :=
  l.jahreskarte || l.fremdeLegitimation || (l.gastkarte && l.lichtbildausweis)

/-- Der Zusammenhang, in dem gefischt wird (§ 13 Abs 3, 4 und 6). -/
structure Umstand where
  /-- Der Fischfang geschieht in Aquarien, Zierteichen, Angelteichen oder Zuchtbetrieben (Abs 6). -/
  ohnePflichtGewaesser : Bool
  /-- Die Bewirtschafterin bzw. der Bewirtschafter fischt selbst oder ist dabei (Abs 3). -/
  bewirtschafterDabei : Bool
  /-- Eine volljährige, selbst zum Fischfang berechtigte Aufsichtsperson begleitet (Abs 4). -/
  aufsichtsperson : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung nach § 13. -/
inductive Pruefung where
  /-- Die Voraussetzungen nach § 13 sind im Modell erfüllt. -/
  | zulaessig
  /-- Abs 6: Für diesen Fischfang sind keine Fischerlegitimationen erforderlich (nicht: erlaubt im Übrigen). -/
  | keineLegitimationErforderlich
  /-- Die Legitimation fehlt (Abs 2 Z 1). -/
  | legitimationFehlt
  /-- Die Lizenz fehlt (Abs 2 Z 2). -/
  | lizenzFehlt
  /-- Ein Kind unter 12 fischt ohne volljährige, berechtigte Aufsichtsperson (Abs 4). -/
  | aufsichtFehlt
  deriving DecidableEq, Repr

/-- § 13 Abs 2 bis 4 und 6: Ob jemand den Fischfang ausüben darf. Ein Kind unter 12 braucht die
    Aufsichtsperson und die Lizenz (Abs 4, die Lizenz entfällt sinngemäß nach Abs 3, wenn die Bewirtschafterin
    bzw. der Bewirtschafter dabei ist); alle anderen die Legitimation und die Lizenz (außer Abs 3). In
    Aquarien, Zierteichen, Angelteichen und Zuchtbetrieben (Abs 6) sind keine Legitimationen erforderlich. -/
def pruefung (geb stichtag : Datum) (l : Legitimationen) (u : Umstand) : Pruefung :=
  if u.ohnePflichtGewaesser then .keineLegitimationErforderlich
  else if !alterErreicht geb stichtag then
    if !u.aufsichtsperson then .aufsichtFehlt
    else if !(l.lizenz || u.bewirtschafterDabei) then .lizenzFehlt
    else .zulaessig
  else if !legitimationGenuegt l then .legitimationFehlt
  else if !(l.lizenz || u.bewirtschafterDabei) then .lizenzFehlt
  else .zulaessig

/-- Beispiele: Alle Ausgänge von `pruefung`. -/
example :
    let l : Legitimationen := ⟨true, false, false, true, true⟩
    let u : Umstand := ⟨false, false, false⟩
    pruefung ⟨1990, 3, 1⟩ ⟨2026, 12, 4⟩ l u = .zulaessig ∧
    pruefung ⟨1990, 3, 1⟩ ⟨2026, 12, 4⟩ { l with jahreskarte := false } u = .legitimationFehlt ∧
    pruefung ⟨1990, 3, 1⟩ ⟨2026, 12, 4⟩ { l with lizenz := false } u = .lizenzFehlt ∧
    pruefung ⟨1990, 3, 1⟩ ⟨2026, 12, 4⟩ { l with lizenz := false } { u with bewirtschafterDabei := true }
      = .zulaessig ∧
    pruefung ⟨1990, 3, 1⟩ ⟨2026, 12, 4⟩ { l with jahreskarte := false } { u with ohnePflichtGewaesser := true }
      = .keineLegitimationErforderlich ∧
    pruefung ⟨2016, 3, 1⟩ ⟨2026, 12, 4⟩ l u = .aufsichtFehlt ∧
    pruefung ⟨2016, 3, 1⟩ ⟨2026, 12, 4⟩ l { u with aufsichtsperson := true } = .zulaessig ∧
    pruefung ⟨2016, 3, 1⟩ ⟨2026, 12, 4⟩ { l with lizenz := false } { u with aufsichtsperson := true }
      = .lizenzFehlt := by
  decide

/-- Befund: Die Jahresfischerkarte (Alter, Eignung, Erklärung) und die Gastkarte kommen erst mit dem
    12. Lebensjahr; wer das Alter nicht erreicht hat, bekommt keine Jahresfischerkarte und keine Gastkarte. -/
theorem jahreskarte_ab_zwoelf (geb stichtag : Datum) (e : Eignung) (er : Bool) (n : Nat)
    (h : alterErreicht geb stichtag = false) :
    jahresfischerkarteAusstellbar geb stichtag e er = false ∧ gastkarteZulaessig geb stichtag n = false := by
  simp [jahresfischerkarteAusstellbar, gastkarteZulaessig, h]

/-- Befund: Wer am 1. März 2014 geboren ist, erreicht das Mindestalter am 1. März 2026, nicht am Tag davor. -/
theorem zwoelfter_geburtstag :
    alterErreicht ⟨2014, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧ alterErreicht ⟨2014, 3, 1⟩ ⟨2026, 2, 28⟩ = false := by
  decide

/-- Befund (§ 16 Abs 3): Eine dritte Gastfischerkarte im Kalenderjahr gibt es nie. -/
theorem dritte_gastkarte_nie (geb stichtag : Datum) (n : Nat) (h : 2 ≤ n) :
    gastkarteZulaessig geb stichtag n = false := by
  simp [gastkarteZulaessig]
  omega

/-- Nicht-Leerheit: Eine Erwachsene kann eine erste und eine zweite Gastkarte lösen, eine dritte nicht;
    eine Zehnjährige keine. -/
example :
    gastkarteZulaessig ⟨1990, 1, 1⟩ ⟨2026, 8, 1⟩ 0 = true ∧ gastkarteZulaessig ⟨1990, 1, 1⟩ ⟨2026, 8, 1⟩ 1 = true ∧
    gastkarteZulaessig ⟨1990, 1, 1⟩ ⟨2026, 8, 1⟩ 2 = false ∧ gastkarteZulaessig ⟨2016, 1, 1⟩ ⟨2026, 8, 1⟩ 0 = false := by
  decide

/-- Befund (§ 15 Abs 1): Die Verweigerung dauert nie länger als die Höchstdauer: Wer `hoechstdauer`
    Jahre oder mehr seit Rechtskraft hinter sich hat, den trifft keine Sperre mehr, welche Dauer die Behörde
    auch festgesetzt hat. -/
theorem sperre_endet_spaetestens (g : Grund) (dauer jahre : Nat) (b : Bool) (h : hoechstdauer g ≤ jahre) :
    sperreWirkt g dauer jahre b = false := by
  simp only [sperreWirkt, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

/-- Nicht-Leerheit: Eine festgesetzte Dauer von zwei Jahren wirkt im zweiten Jahr, nicht im dritten; bei
    Tierquälerei wirkt sie nicht, wenn die Verurteilung der beschränkten Auskunft unterliegt. -/
example :
    sperreWirkt .schwerwiegendeUebertretung 2 1 false = true ∧
    sperreWirkt .schwerwiegendeUebertretung 2 2 false = false ∧
    sperreWirkt .tierquaelerei 10 9 false = true ∧ sperreWirkt .tierquaelerei 10 9 true = false ∧
    sperreWirkt .schwerwiegendeUebertretung 5 2 true = true := by
  decide

/-- Befund: Bei Verurteilung wegen Tierquälerei kann die Verweigerung länger dauern als bei schwerwiegenden
    Übertretungen. -/
theorem hoechstdauer_tierquaelerei_laenger :
    hoechstdauer .schwerwiegendeUebertretung < hoechstdauer .tierquaelerei := by decide

/-- Befund (§ 13): Ohne Ausnahme für das Gewässer, ohne Legitimation und ohne Kind unter 12 in Begleitung
    ist der Fischfang nie zulässig. -/
theorem fischfang_ohne_legitimation_nie_zulaessig (geb stichtag : Datum) (l : Legitimationen) (u : Umstand)
    (hl : legitimationGenuegt l = false) (hu : u.ohnePflichtGewaesser = false)
    (ha : alterErreicht geb stichtag = true) :
    pruefung geb stichtag l u = .legitimationFehlt := by
  simp [pruefung, hl, hu, ha]

/-- Nicht-Leerheit zu `fischfang_ohne_legitimation_nie_zulaessig`: Die Annahmen sind erfüllbar. -/
example : ∃ geb stichtag l u,
    legitimationGenuegt l = false ∧ Umstand.ohnePflichtGewaesser u = false ∧
    alterErreicht geb stichtag = true := by
  exact ⟨⟨1990, 3, 1⟩, ⟨2026, 12, 4⟩, ⟨false, false, false, true, true⟩, ⟨false, false, false⟩, by decide⟩

end AustrianLawLean.OoeFischG.Legitimation
