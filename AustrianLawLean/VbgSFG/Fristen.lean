import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Stiftungs- und Fondsgesetz Vorarlberg (VbgSFG, Gesetzesnummer 20000280): Fristen, Vermögensgrenze, Umwandlung, Abschluss

Das Modell rechnet die Fristen, die das Gesetz an ein Ereignis oder an einen festen Tag knüpft: die Vorlage der Stiftungssatzung und des
Organvorschlags durch den Stiftungskurator („binnen drei Monaten ab seiner Bestellung“, § 8 Abs 2 lit b), die Bekanntgabe weiterer Bestellungen
und Abberufungen („innerhalb von zwei Wochen“, § 9 Abs 4), die Vorlage der Unterlagen an die Behörde („bis zum 30. Juni eines jeden Jahres“,
§ 11 Abs 2). Dazu die Vermögensgrenze der Errichtung (50.000 Euro, § 5 Abs 1 lit c), die Umwandlung in einen Fonds (mindestens zehn Jahre,
§ 13 Abs 1) und die Voraussetzungen einer Zweckänderung (§ 12 Abs 4). Für Fonds gelten die Zahlen über § 16 („sinngemäß“ für die §§ 8, 9, 11 und 12;
der Fondskurator hat dieselben drei Monate). Die Umwandlung (§ 13) gilt nur für Stiftungen, § 16 nennt sie nicht.

## Geltungsbeginn

Die Fassung des RIS-Auszugs gilt für § 8, § 11, § 12 und § 13 seit 4. August 2018 (LGBl. Nr. 40/2018); die Fassungen davor (ab 11. April 2003)
sind nicht gelesen. § 9 Abs 4 gilt in der Fassung seit 18. April 2020 (LGBl. Nr. 24/2020); die Fassung davor (4. August 2018 bis 17. April 2020)
ist nicht gelesen. § 5 Abs 1 lit c (Vermögensgrenze) gilt seit 4. August 2018. Die Fristfunktionen (`rechtzeitig`,
`abschlussRechtzeitig`) sagen deshalb für ein Ereignis vor diesen Tagen `offen`, statt die heutige Frist zurückzurechnen. Die
Vermögensgrenze, die Umwandlung und die Zweckänderung haben keinen Stichtag; sie gelten nur für die heutige Fassung (seit 4. August 2018). Der Stand ist der 30. Dezember 2026.

**Frühjahr 2020:** Berührt die Frist die Zeit vom 22. März bis 30. April 2020, ist eine Handlung nach dem
rechnerischen Ende `offen` (bis zum Ende bleibt sie rechtzeitig, weil eine Hemmung nur verlängern könnte). Die COVID-19-Gesetze hemmen Fristen
vor Behörden und Gerichten; ob sie die Pflichten der Stiftungsorgane berühren, ist hier nicht geprüft.

## Annahmen (Zählweise, Ereignis, „30. Juni“, Verschiebung)

* **Ereignistag:** Bestellung, Abberufung und Genehmigung sind Eingabewerte; wann ein Bescheid wirkt (Zustellung oder Erlassung), sagt das Gesetz
  nicht. Der Ereignistag zählt nicht mit.
* **Monate:** kalendermäßig (`Datum.plusMonate`, Monatsende bei fehlendem Tag). Wochen zählen als Tage (`Datum.plusTage`, 7 Tage je Woche).
* **„Bis zum 30. Juni“ (§ 11 Abs 2)** ist der 30. Juni des Folgejahres für das abgelaufene Kalenderjahr.
* **Tag der Handlung:** `tag` ist der Tag, an dem die Eingabe bei der Behörde einlangt; ein Postlauf ist nicht geprüft.
* **Geltungsbereich (§ 1):** Alle Ergebnisse setzen voraus, dass die Stiftung oder der Fonds unter § 1 des Gesetzes fällt (nicht über den
  Interessenbereich des Landes hinaus; Ausnahmen und Sonderfälle des § 1 sind nicht modelliert).
* **Art 5 EuFrÜb** (Europäisches Fristenübereinkommen): ob er Fristen der Stiftungsorgane erfasst, ist nicht geprüft; das Modell lässt die Frage
  offen und rechnet nicht mit einer Verschiebung nach Art 5.
* **Verschiebung:** Fällt ein rechnerisches Ende auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, sagt das Gesetz nicht, ob es auf
  den nächsten Werktag rückt. Das Modell rechnet beide Enden (`rechtzeitigMitOderOhneVerschiebung`): `ja` bis zum rechnerischen Ende, `nein`
  nach dem verschobenen, dazwischen `offen`.
* **Vermögen (§ 5 Abs 1 lit c):** Das Vermögen wird in Cent angegeben; der Tag der Messung nennt das Gesetz nicht. Ohne Vermögen ist das Ergebnis `offen`.

## Befunde

* **Der Kurator hat in Vorarlberg drei Monate, in Oberösterreich sechs** (`kurator_drei_monate_beispiel`, § 8 Abs 2 lit b; OÖ § 6 Abs 4 Z 3).
  Eine Vorlage am 16. Juni 2027 nach einer Bestellung am 15. März 2027 ist in Vorarlberg zu spät.
* **Die Abschlussunterlagen sind bis 30. Juni fällig** (`abschluss_30_juni`, § 11 Abs 2): Am 30. Juni 2027 (Mittwoch) ist die Vorlage `ja`,
  am 1. Juli 2027 `nein`. Das Gesetz setzt keine Nachfrist.
* **Die Vermögensgrenze der Errichtung ist eine Mindestgrenze** (`vbg_vermoegen_grenze`, § 5 Abs 1 lit c): Bei 49.999,99 Euro ist sie nicht erfüllt,
  bei genau 50.000 Euro erfüllt. Sie gilt für Stiftungen; bei Fonds ist das Vermögen nach § 16 jedenfalls dann hinreichend, wenn bei der
  Gründung die Erfüllung des Fondszwecks zu erwarten ist. Die zweite Voraussetzung („hinreichend“) ist eine Wertung, die das Modell nicht trifft.
* **Die Umwandlung in einen Fonds verlangt zehn Jahre Erfüllung** (`umwandlung_zehn_jahre`, § 13 Abs 1): Bei neun Jahren ist die Pflicht nach dem
  Wortlaut nicht gegeben.
* **Zweckänderung nur bei einer der drei Bedingungen** (`zweckaenderung_alternativen`, § 12 Abs 4 lit a bis c): Ist keine erfüllt, ist die Änderung
  nicht zulässig; ist eine erfüllt, steht sie nicht entgegen. Das Modell sagt nicht, dass die Änderung erfolgt: Organbeschluss und Genehmigung nach
  § 12 Abs 1 bleiben.

## Rechtsprechung

Titelsuche „Stiftungs- und Fondsgesetz“ (Vorarlberg, Stand 30. 12. 2026): keine Entscheidung zu einer dieser Fristen oder Schwellen gefunden
(Vwgh, Lvwg, Vfgh). Beim OGH und je Paragraph wurde nicht gesucht. Keine Rechtssätze zitiert.

## Nicht modelliert

* § 4 Abs 3 und 4 (Form der Stiftungserklärung, Verlassenschaftsgericht), § 6 (Name und Sitz), § 7 (Inhalt der Satzung): Voraussetzungen, keine Frist.
* § 5 Abs 2 bis 8: Sacheinlagen, Liegenschaften (§ 5 Abs 3 beschränkt Stiftungen, deren Erträge voraussichtlich auf längere Zeit oder dauernd nur der
  Erhaltung von Liegenschaften dienen, die den Stiftungszweck nicht unmittelbar erfüllen; § 5 Abs 4: bei Todes wegen fehlendem Vermögen allenfalls
  ein Fonds; keine Eingabe des Modells), Parteistellung, Verlautbarung.
* § 8 Abs 1, 3, 4 (Bestellung des Kurators, Entschädigung) und § 9 Abs 3, 5, 6 (Organe, Haftung): keine Frist.
* § 9 Abs 3 Satz 3 („angemessene Frist“, Aufforderung an den Stifter): die Behörde setzt die Frist.
* § 10 (Vermögensverwaltung, Verwendung der Erträge): Pflichten ohne Frist; die Grenze von 50.000 Euro („zu keiner Zeit unterschreitet“) ist
  nicht als Rechenregel modelliert, weil die Verwendung eine Wertung der Organe ist.
* § 2 Abs 1 Satz 2 (Verwendung des Vermögens): Wertung der Verwendung, keine Frist.
* § 12 Abs 1 und 3 (Genehmigung der Satzungsänderung, Name): Genehmigung ohne Frist; die Namensregel ist nicht als Frist modelliert.
* § 11 Abs 3 bis 7 (Prüfung, Genehmigung von Immobiliengeschäften, Stiftungskommissär): Prüfung auf Kosten der Stiftung und die Genehmigung ohne
  Frist. Die Fristen der Behörde (§ 11 Abs 5) setzt sie selbst.
* § 12 Abs 2 (Auftrag an die Organe, Frist „innerhalb der eingeräumten Frist“): die Behörde setzt die Frist.
* § 14 (Auflösung), § 15 (Vermögensanfall): Voraussetzungen und Zuweisung, keine Frist.
* § 19 (Übergangsbestimmungen für Stiftungen vor 1925 und vor Inkrafttreten): Die Satzungen sind „soweit erforderlich“ anzupassen; eine Frist nennt
  das Gesetz nicht.
* § 18 (wirtschaftliche Eigentümer, Meldung an Statistik Austria): über das Registergesetz geregelt.
* § 21 (erstmalige Meldung der wirtschaftlichen Eigentümer, drei Monate nach Kundmachung der Novelle LGBl. 40/2018): abgelaufen, keine heutige
  Folge; nicht modelliert.
* Die Fassungen vor 4. August 2018 (§§ 5, 8, 11, 12, 13) und vor 18. April 2020 (§ 9 Abs 4): nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Stiftungs- und Fondsgesetz Vorarlberg: Fristen des Kurators, Bekanntgabe der Organe, Abschlussunterlagen bis 30. Juni, Vermögensgrenze, Umwandlung in einen Fonds, Zweckänderung | `kurator_drei_monate_beispiel`, `abschluss_30_juni`, `vbg_vermoegen_grenze`, `umwandlung_zehn_jahre`, `zweckaenderung_alternativen`

namespace AustrianLawLean.VbgSFG.Fristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-!
@nicht-modelliert 20000280/p5/abs1/satz1: Einleitungssatz der Genehmigung.
@nicht-modelliert 20000280/p5/abs1/lita: Form der Stiftungserklärung (§ 4).
@nicht-modelliert 20000280/p5/abs1/litb: gemeinnütziger oder wohltätiger Zweck, Wertung.
@nicht-modelliert 20000280/p5/abs2-3: Nachweis von Sacheinlagen und Liegenschaften.
@nicht-modelliert 20000280/p5/abs4-8: Fonds statt Stiftung, Parteistellung, Ergänzung der Satzung, Spruch, Verlautbarung.
@nicht-modelliert 20000280/p8/abs1: Bestellung des Kurators, ohne Frist.
@nicht-modelliert 20000280/p8/abs2/satz1: Einleitungssatz der Aufgaben.
@nicht-modelliert 20000280/p8/abs2/lita: vorläufige Vertretung und Verwaltung.
@nicht-modelliert 20000280/p8/abs2/litb/satz2: Bedachtnahme auf Vorschläge.
@nicht-modelliert 20000280/p8/abs3-4: Abberufung, Entschädigung, Ende.
@nicht-modelliert 20000280/p9/abs1-3: Aufgaben, Eignung und erstmalige Bestellung; die Frist in Abs 3 setzt die Behörde.
@nicht-modelliert 20000280/p9/abs5-6: Barauslagen, Entschädigung, Haftung.
@nicht-modelliert 20000280/p11/abs1: Aufsicht und Einsichtsrecht.
@nicht-modelliert 20000280/p11/abs2/satz1: Inhalt der Unterlagen; die Frist in Satz 2.
@nicht-modelliert 20000280/p11/abs3-7: Prüfung, Genehmigung von Liegenschaftsgeschäften, Aufträge mit Frist der Behörde, Abberufung, Kommissär.
@nicht-modelliert 20000280/p12/abs1-3: Satzungsänderung, Auftrag mit Frist der Behörde, Namensänderung.
@nicht-modelliert 20000280/p13/abs2-3: Umwandlung durch Satzungsänderung, Organe und Name.
-/

/-- Die Fristen dieses Moduls. Die Fonds-Fälle haben dieselben Zahlen wie die Stiftungsfälle (§ 16 mit §§ 8 und 9). -/
inductive Frist where
  /-- § 8 Abs 2 lit b: „die Vorlage der Stiftungssatzung sowie eines Vorschlags … binnen drei Monaten ab seiner Bestellung“ (Fondskurator: § 16). -/
  | kuratorSatzung
  /-- § 9 Abs 4: „Jede weitere Bestellung oder Abberufung von Stiftungsorganen ist der Behörde innerhalb von zwei Wochen … bekannt zu geben“ (Fonds: § 16). -/
  | organBekanntgabe
  deriving DecidableEq, Repr

/-- Der Tag, ab dem die Fassung gilt, die das Modell kennt: 4. August 2018 (LGBl. 40/2018) für den Kurator, 18. April 2020 (LGBl. 24/2020) für § 9 Abs 4. -/
def Frist.fassungStichtag : Frist → Datum
  | .kuratorSatzung => ⟨2018, 8, 4⟩
  | .organBekanntgabe => ⟨2020, 4, 18⟩

/-- @key 20000280/p8/abs2/litb/satz1
@key 20000280/p9/abs4
Das rechnerische Ende: drei Kalendermonate (§ 8 Abs 2 lit b), zwei Wochen als 14 Tage (§ 9 Abs 4). -/
def Frist.rechnerischesEnde : Frist → Datum → Datum
  | .kuratorSatzung, d => d.plusMonate 3
  | .organBekanntgabe, d => d.plusTage 14

/-- Ob eine Handlung am Tag `tag` rechtzeitig ist, wenn die Frist am Tag `ereignis` beginnt. Vor `fassungStichtag` `offen` (Fassung nicht gelesen).
    Berührt die Frist die Zeit vom 22. März bis 30. April 2020, ist eine Handlung nach dem rechnerischen Ende `offen`
    (COVID-19-Gesetze könnten die Frist nur verlängern, siehe Kopf). Sonst `ja` bis zum rechnerischen Ende,
    `nein` nach dem verschobenen Ende, dazwischen `offen` (Lesart, siehe Kopf). -/
def rechtzeitig (f : Frist) (ereignis tag : Datum) : Wertung :=
  let ende := f.rechnerischesEnde ereignis
  if Datum.lt ereignis f.fassungStichtag then .offen
  else if Datum.le ereignis ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende && Datum.lt ende tag then .offen
  else rechtzeitigMitOderOhneVerschiebung ende tag

/-- @key 20000280/p11/abs2/satz2
§ 11 Abs 2: die Unterlagen für das abgelaufene Kalenderjahr „bis zum 30. Juni eines jeden Jahres“: der 30. Juni des Folgejahres. -/
def abschlussEnde (jahr : Nat) : Datum := ⟨jahr + 1, 6, 30⟩

/-- Ob die Unterlagen für das Kalenderjahr `jahr` am Tag `tag` rechtzeitig sind (mit oder ohne Verschiebung auf einen Werktag). Vor 4. August 2018 `offen`.
    Die Frist läuft vom Jahresende bis zum 30. Juni; berührt sie die Zeit vom 22. März bis 30. April 2020, ist nur eine Vorlage nach dem
    30. Juni `offen` (wie `rechtzeitig`). -/
def abschlussRechtzeitig (jahr : Nat) (tag : Datum) : Wertung :=
  if Datum.lt (abschlussEnde jahr) ⟨2018, 8, 4⟩ then .offen
  else if Datum.le ⟨jahr, 12, 31⟩ ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (abschlussEnde jahr) &&
      Datum.lt (abschlussEnde jahr) tag then .offen
  else rechtzeitigMitOderOhneVerschiebung (abschlussEnde jahr) tag

/-- @key 20000280/p5/abs1/litc
§ 5 Abs 1 lit c: das Vermögen muss „einen Wert von mindestens 50.000 Euro hat“. Das Vermögen in Cent. `ja` ab 5 000 000 Cent, `nein` darunter,
    `offen` ohne Angabe des Vermögens. -/
def vermoegenGrenze (vermoegenCent : Option Nat) : Wertung :=
  match vermoegenCent with
  | none => .offen
  | some v => if 5000000 ≤ v then .ja else .nein

/-- @key 20000280/p13/abs1
§ 13 Abs 1: Umwandlung in einen Fonds, wenn die Erträge zur dauernden Erfüllung „auch bei Änderung der Stiftungssatzung nicht mehr ausreichend
    wären“ und die Erfüllung durch die Verwertung „voraussichtlich durch mindestens zehn Jahre gewährleistet ist“. Reichen die Erträge, `nein`;
    sonst `ja` ab zehn Jahren, `nein` darunter. -/
def umwandlungPflicht (ertraegeReichen : Bool) (jahre : Nat) : Wertung :=
  if ertraegeReichen then .nein
  else if 10 ≤ jahre then .ja
  else .nein

/-- @key 20000280/p12/abs4
§ 12 Abs 4: eine Änderung des Stiftungszwecks darf „nur dann erfolgen, wenn“ a) ohne Änderung die Aufgaben nicht oder nur unter geänderten
    Bedingungen erfüllbar sind, b) der Zweck nicht mehr gemeinnützig oder wohltätig wäre oder c) die Änderung dem Willen des Stifters offenkundig
    besser entspricht. Eine der drei Bedingungen genügt (`ja`: die Änderung steht nicht entgegen); keine (`nein`); sonst `offen`. Organbeschluss und
    Genehmigung nach § 12 Abs 1 sind nicht Teil des Ergebnisses. -/
def zweckaenderungKeinHindernis (a b c : Wertung) : Wertung :=
  match a, b, c with
  | .ja, _, _ => .ja
  | _, .ja, _ => .ja
  | _, _, .ja => .ja
  | .nein, .nein, .nein => .nein
  | _, _, _ => .offen

/-- Die Kurator-Frist: Bestellung am 15. März 2027 (Montag) endet am 15. Juni 2027 (Dienstag), nicht am 16. Juni (Mittwoch). Der Kurator
    in Oberösterreich hätte bis September. -/
theorem kurator_drei_monate_beispiel :
    rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 6, 15⟩ = .ja ∧
    rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 6, 16⟩ = .nein ∧
    rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 6, 13⟩ = .ja := by
  decide +kernel

/-- Die Bekanntgabe nach § 9 Abs 4: Bestellung am 1. März 2027 (Montag), zwei Wochen, bis 15. März 2027; am 16. März ist es zu spät. -/
theorem vbg_bekanntgabe_zwei_wochen :
    rechtzeitig .organBekanntgabe ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    rechtzeitig .organBekanntgabe ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel

/-- Die Unterlagen 2026 sind bis 30. Juni 2027 (Mittwoch) vorzulegen: `ja` am 30. Juni, `nein` am 1. Juli (Donnerstag); vor 2018 `offen`; die Frist
    für 2019 läuft bis 30. Juni 2020 und berührt das Frühjahr 2020, deshalb am 30. Juni 2020 `ja`, am 1. Juli 2020 `offen`. -/
theorem abschluss_30_juni :
    abschlussRechtzeitig 2026 ⟨2027, 6, 30⟩ = .ja ∧
    abschlussRechtzeitig 2026 ⟨2027, 7, 1⟩ = .nein ∧
    abschlussRechtzeitig 2010 ⟨2011, 6, 30⟩ = .offen ∧
    abschlussRechtzeitig 2019 ⟨2020, 6, 30⟩ = .ja ∧
    abschlussRechtzeitig 2019 ⟨2020, 7, 1⟩ = .offen := by
  decide +kernel

/-- Die Unterlagen für 2028: der 30. Juni 2029 ist ein Samstag; am Montag `offen`, am Dienstag `nein`. -/
example : abschlussRechtzeitig 2028 ⟨2029, 7, 2⟩ = .offen ∧ abschlussRechtzeitig 2028 ⟨2029, 7, 3⟩ = .nein := by decide +kernel

/-- Die Vermögensgrenze: genau 50.000 Euro (5 000 000 Cent) erfüllt sie, 49.999,99 Euro nicht; ohne Angabe `offen`. -/
theorem vbg_vermoegen_grenze :
    vermoegenGrenze (some 5000000) = .ja ∧
    vermoegenGrenze (some 4999999) = .nein ∧
    vermoegenGrenze none = .offen := by
  decide +kernel

/-- Die Umwandlung: neun Jahre Erfüllung reichen nicht, zehn Jahre schon; bei ausreichenden Erträgen gibt es keine Umwandlung. -/
theorem umwandlung_zehn_jahre :
    umwandlungPflicht false 9 = .nein ∧
    umwandlungPflicht false 10 = .ja ∧
    umwandlungPflicht true 25 = .nein := by
  decide +kernel

/-- Die Zweckänderung: keine der drei Bedingungen `nein`, eine `ja`, und ohne Angabe `offen`. Ein `ja` heißt nur „steht nicht entgegen“. -/
theorem zweckaenderung_alternativen :
    zweckaenderungKeinHindernis .nein .nein .nein = .nein ∧
    zweckaenderungKeinHindernis .offen .ja .nein = .ja ∧
    zweckaenderungKeinHindernis .nein .offen .nein = .offen := by
  decide +kernel

end AustrianLawLean.VbgSFG.Fristen
