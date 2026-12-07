import AustrianLawLean.Grundlagen.Stufenbau

/-!
# Auslegungsquellen ohne Rang („Praxis“): Erlässe, Richtlinien, Informationsseiten, Materialien

Fassung: RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0. Dokumentnummern: Art 18 B-VG `NOR40139660`,
Art 20 B-VG `NOR40260252`, Art 87 B-VG `NOR40139674`, Art 89 B-VG `NOR40152506`, Art 134 B-VG `NOR40263244`,
Art 139 B-VG `NOR40152547`, Art 140 B-VG `NOR40152548`, § 4 BGBlG `NOR40263272`, § 411 ZPO `NOR12020548`.

Anlass: Entscheidung von Harald Schilly vom 7. 12. 2026 zu Issue #47: Der Stufenbau (`Grundlagen.Stufenbau`) bleibt unverändert.
Quellen, die das Recht erklären, aber nicht binden, bekommen einen eigenen Typ neben `Stufe`, keine eigene Stufe: „Regierung direkt
macht keine Gesetze“. Die Praxis steht außerhalb der Gesetzgebung und erklärt Gesetze.

## Was modelliert ist

* **`Auslegungsart`:** Erlass, Richtlinie eines Ministeriums (etwa Einkommensteuerrichtlinien, Lohnsteuerrichtlinien),
  Informationsseite einer Behörde (oesterreich.gv.at, usp.gv.at, bmf.gv.at), Gesetzesmaterialien (Erläuterungen zur Regierungsvorlage,
  Ausschussberichte). Eine `Quelle` hat dazu drei Merkmale: ob sie eine generelle **Weisung** an nachgeordnete Organe ist, ob sie
  **Außenwirkung** hat (imperativ und die Rechtssphäre von Rechtsunterworfenen verbindlich gestaltend) und ob sie **kundgemacht**
  ist (im Bundesgesetzblatt II). Alle drei sind Tatsachenparameter.
* **`Grundlage`:** Was bei einer Entscheidung vor einem liegt: eine `Norm` (mit `Stufe`, `Stufenbau`) oder eine Auslegungsquelle.
  `Grundlage.rang?` ist bei einer Auslegungsquelle immer `none`. `Grundlage.siegt` setzt `Stufenbau.siegt` auf Grundlagen fort und ist
  für Auslegungsquellen immer falsch; `Grundlage.verdraengt` und `Grundlage.derogiert` ebenso.
* **`Quelle.einordnung`:** Auslegungshilfe, (generelle) Weisung oder Verordnung. Eine Quelle mit Außenwirkung ist nach ihrem Inhalt eine
  Verordnung (materieller Verordnungsbegriff) und dann **keine Auslegungsquelle mehr**, sondern eine Norm (`Quelle.alsNorm?`); ohne
  gehörige Kundmachung ist sie gesetzwidrig (`Quelle.gesetzwidrigWegenKundmachung`).
* **`bindung`:** wen eine Auslegungsquelle bindet (`Adressat`): nur das weisungsgebundene Organ, und auch das nicht, wenn ein
  Ablehnungsgrund nach Art 20 Abs 1 B-VG vorliegt; nicht das weisungsfreie Organ, nicht Gerichte, nicht Rechtsunterworfene.
* **`Stuetze`, `Annahme`, `Gruendung`, `ausgewiesen`:** Worauf sich eine Annahme des Modells stützt (Wortlaut, Rechtsprechung, nur eine
  Auslegungsquelle, Schluss aus dem Schweigen), und eine Funktion, die Annahmen erkennt, die **nur** auf Auslegungsquellen beruhen.

## Belege

* **Verwaltung nur auf Grund der Gesetze.** Art 18 Abs 1 B-VG: „Die gesamte staatliche Verwaltung darf nur auf Grund der Gesetze
  ausgeübt werden.“ Art 18 Abs 2 B-VG: „Jede Verwaltungsbehörde kann auf Grund der Gesetze innerhalb ihres Wirkungsbereiches
  Verordnungen erlassen.“ VfGH V 243/2025 (9. 3. 2026), Rechtssatz (RIS, `JFR_20260309_25V00243_01`): „Das heißt, dass eine Verordnung bloß
  präzisieren darf, was in den wesentlichen Konturen bereits im Gesetz selbst vorgezeichnet wurde.“
* **Bindung durch Weisung.** Art 20 Abs 1 B-VG: „[…] Sie sind den ihnen vorgesetzten Organen für ihre amtliche Tätigkeit verantwortlich
  und, soweit in Gesetzen gemäß Abs. 2 nicht anderes bestimmt ist, an deren Weisungen gebunden. Das nachgeordnete Organ kann die Befolgung
  einer Weisung ablehnen, wenn die Weisung entweder von einem unzuständigen Organ erteilt wurde oder die Befolgung gegen strafgesetzliche
  Vorschriften verstoßen würde.“ Art 20 Abs 2 B-VG: „Durch Gesetz können Organe […] von der Bindung an Weisungen der ihnen vorgesetzten
  Organe freigestellt werden.“
* **Richter sind nicht an Weisungen gebunden.** Art 87 Abs 1 B-VG: „Die Richter sind in Ausübung ihres richterlichen Amtes unabhängig.“
  Art 134 Abs 7 B-VG: „Die Mitglieder der Verwaltungsgerichte und des Verwaltungsgerichtshofes sind Richter. Art. 87 Abs. 1 und 2 und Art.
  88 Abs. 1 und 2 sind mit der Maßgabe sinngemäß anzuwenden, […]“. Art 89 Abs 1 B-VG: „Die Prüfung der Gültigkeit gehörig kundgemachter
  Verordnungen, […] Gesetze und Staatsverträge steht, soweit in den folgenden Absätzen nicht anderes bestimmt ist, den ordentlichen
  Gerichten nicht zu.“ (Die Gerichte sind an Gesetze und gehörig kundgemachte Verordnungen gebunden, nicht an Erlässe: Das ist der Schluss
  des Modells aus diesen Texten und aus den Rechtssätzen unten; im Verfassungstext steht „Gerichte sind an Erlässe nicht gebunden“
  nicht. Für die ordentlichen Gerichte sagt es der OGH, RS0109975 Beisatz T1 (9 ObA 96/22s, 16. 2. 2023): „Verwaltungsverordnungen“
  stellen „keine für Gerichte verbindliche Rechtsquelle dar“.)
* **Erlass ohne Außenwirkung ist eine Weisung.** OGH 9 ObA 77/98h u. a., RS0109975 (RIS, `JJR_19980429_OGH0002_009OBA00077_98H0000_001`):
  „Nur Rechtsvorschriften, die sich an Rechtsunterworfene richten, sind Verordnungen“ […] „sind jedoch keine Verordnungen im Sinne des B-VG,
  sondern Weisungen.“ § 4 Abs 1 Z 2 BGBlG (Bundesgesetzblatt II): „[…] der Verordnungen der Bundesregierung und der Bundesminister, […]
  nicht jedoch der an unterstellte Verwaltungsorgane gerichteten allgemeinen Weisungen (Verwaltungsverordnungen);“. VfGH V 60/89
  (1. 3. 1990), Rechtssatz (RIS, `JFR_10099699_89V00060_01`): „[…] versteht man unter einer Verordnung die von einer Verwaltungsbehörde
  erlassene generelle Rechtsnorm; das bedeutet, daß sich der Akt an eine allgemein bestimmte Vielzahl von Personen richten und für diese
  unmittelbar rechtsverbindlich sein muß.“ und, zum Erlass an nachgeordnete Behörden: „[…] damit werden lediglich Dienstpflichten der
  Organwalter dieser Behörden begründet, nicht aber Rechte oder Pflichten sonstiger Personen. Dieser Erlaß ist sohin als
  Verwaltungsverordnung einzustufen.“
* **Erlass mit Außenwirkung ist eine Verordnung; ohne gehörige Kundmachung gesetzwidrig.** VfGH V 95/2021 u. a. (23. 6. 2021), Rechtssatz
  (RIS, `JFR_20210623_21V00095_01`, Sammlungsnummer 20472): „Für die Qualität als Verordnung ist nicht der formelle Adressatenkreis,
  sondern der Inhalt des Verwaltungsaktes maßgeblich.“ […] „Der VfGH bleibt daher bei seiner dem Prüfungsbeschluss zugrunde gelegten
  Rechtsauffassung, dass es sich bei diesen Teilen der Erlässe um Rechtsverordnungen handelt. Diese Verordnungen hätten gemäß §4 Abs1 Z2
  BGBlG im Bundesgesetzblatt II verlautbart werden müssen. Eine derartige Kundmachung ist jedoch nicht erfolgt. Die Verordnungen erweisen
  sich daher als gesetzwidrig.“ VfGH V 243/2025 (9. 3. 2026), Rechtssatz (`JFR_20260309_25V00243_01`): „[…] sind die in Prüfung gezogenen
  Bestimmungen schon mangels gehöriger Kundmachung gesetzwidrig.“ VfGH V 12/2024 (16. 9. 2024), Rechtssatz (`JFR_20240916_24V00012_01`):
  „[…] mangels gehöriger Kundmachung gesetzwidrig sind.“ VfGH V 282/2021 u. a. (1. 3. 2022) (`JFR_20220301_21V00282_01`) sagt dasselbe für
  Erlässe des Bundesministers für Landesverteidigung zu Mehrdienstleistungen. Art 139 Abs 3 Z 3 B-VG: Gelangt der Verfassungsgerichtshof zur
  Auffassung, dass die ganze Verordnung „in gesetzwidriger Weise kundgemacht wurde, so hat er die ganze Verordnung als gesetzwidrig
  aufzuheben“.
* **Nicht jeder Erlass ist eine Verordnung.** VfGH V 27/2024 (20. 6. 2024), Rechtssatz (`JFR_20240620_24V00027_01`): Der Erlass sei „nicht
  als Verordnung iSd Art139 B-VG zu qualifizieren […], weil damit insgesamt keine über die gesetzlichen Regelungen hinausgehenden
  Anordnungen und damit keine Außenwirkung für Rechtsunterworfene getroffen werden.“
* **Richtlinien (Einkommensteuerrichtlinien) und Erlässe binden das Gericht nicht.** VwGH 97/15/0005 (22. 9. 1999), Rechtssatz (RIS,
  `JWR_1997150005_19990922X03`): „Bei den Einkommensteuerrichtlinien handelt es sich mangels Kundmachung im Bundesgesetzblatt um keine für
  den VwGH beachtliche Rechtsquelle. Erlässe der Finanzverwaltung begründen keine Rechte und Pflichten der Steuerpflichtigen“. VwGH
  2003/14/0053 (13. 12. 2007), Rechtssatz (`JWR_2003140053_20071213X03`): „Bei den Einkommensteuerrichtlinien 2000 handelt es sich mangels
  Kundmachung im Bundesgesetzblatt um keine für den Verwaltungsgerichtshof beachtliche Rechtsquelle.“ VwGH 2005/14/0093 (20. 9. 2006),
  Rechtssatz (`JWR_2005140093_20060920X01`): Richtlinien „stellen“ „mangels Kundmachung im Bundesgesetzblatt keine für den
  Verwaltungsgerichtshof beachtliche Rechtsquelle dar“, und zwar „in ständiger Rechtsprechung“. Diese Rechtssätze betreffen den VwGH;
  für Verwaltungsgerichte der Länder und Bundesverwaltungsgericht ist es eine Übertragung (Art 134 Abs 7 B-VG: Richter), nicht abgefragt.
* **Gesetzesmaterialien.** OGH RS0008776 (4 Ob 56/75 u. a., `JJR_19751007_OGH0002_0040OB00056_7500000_001`): „Die historische Auslegung,
  die Feststellung des Willens des geschichtlichen Gesetzgebers an Hand des Gesetzesmaterialien, bedarf besonderer Vorsicht, weil diese
  nicht Gesetz geworden sind und mit dem wahren Willen des Gesetzgebers nicht übereinstimmen müssen. Sie hat aber eine gewisse Vermutung
  der Richtigkeit für sich.“ OGH RS0008799 (2 Ob 464/60 u. a., `JJR_19610105_OGH0002_0020OB00464_6000000_001`): „Ein Rechtssatz, der im
  Gesetz nicht angedeutet ist und nur in den Materialien steht, kann nicht durch Auslegung Geltung erlangen“. OGH RS0088919 (13 Os 64/75
  u. a., `JJR_19750729_OGH0002_0130OS00064_7500000_002`): „Denn den Gesetzesmaterialien kommt nicht eine Bedeutung zu, die sie dem Gesetz
  gleichstellt oder im Ergebnis sogar diesem überordnet.“

## Rechtsprechung gehört nicht in `Auslegungsart` (Entscheidung im Paket)

Entscheidungen und Rechtssätze sind **keine** Auslegungsquellen im Sinn dieses Moduls, sondern bleiben getrennt (`Stuetze.rechtsprechung`),
aus drei Gründen. (1) Eine rechtskräftige Entscheidung bindet im Einzelfall die Parteien: § 411 Abs 1 ZPO: „Durch ein Rechtsmittel nicht
mehr anfechtbare Urtheile sind der Rechtskraft insoweit theilhaft, als in dem Urtheile über einen durch Klage oder Widerklage geltend
gemachten Anspruch […] entschieden ist“. Ein Erlass oder eine Informationsseite bindet niemanden außerhalb der Weisungskette. (2) Erkenntnisse
des VfGH, die eine Norm aufheben, wirken allgemein: Art 139 Abs 6 B-VG: „[…] so sind alle Gerichte und Verwaltungsbehörden an den Spruch
des Verfassungsgerichtshofes gebunden.“; Art 140 Abs 7 B-VG sagt dasselbe für Gesetze. Das ist Bindung kraft Verfassung, nicht Auslegung.
(3) Ein **Rechtssatz** im RIS ist die Zusammenfassung einer oder mehrerer Entscheidungen und hat selbst keinen Rang und keine Bindung;
was bindet, ist die Entscheidung im Einzelfall (und beim VfGH der Spruch). Ob und wie weit gefestigte Rechtsprechung andere Gerichte
bindet (die Wirkung über den Einzelfall hinaus), wurde nicht belegt und ist **offen**; das Modell nimmt keine Bindung an und keine
Rangstufe (`Stufe` kennt keine Rechtsprechung, nur den `einzelakt`). Der Ausweis einer Annahme als „nur Auslegungsquelle“ (`Gruendung`)
trifft deshalb Annahmen, die ohne Wortlaut und ohne Rechtsprechung dastehen; eine Annahme mit einer Entscheidung ist es nicht.

## Spannungen

### Der Erlass ist nach der Bezeichnung eine Auslegungshilfe, nach dem Inhalt oft eine Verordnung
**Art:** Höchstgericht

**Wortlaut:** § 4 Abs 1 Z 2 BGBlG „[…] nicht jedoch der an unterstellte Verwaltungsorgane gerichteten allgemeinen Weisungen
(Verwaltungsverordnungen);“ (NOR40263272)

**Rechtsprechung:** VfGH V 95/2021 u. a., Rechtssatz: „Für die Qualität als Verordnung ist nicht der formelle Adressatenkreis, sondern der
Inhalt des Verwaltungsaktes maßgeblich.“ VfGH V 243/2025, Rechtssatz: Die Haartracht-Bestimmungen eines Erlasses seien „schon mangels
gehöriger Kundmachung gesetzwidrig“.

**Modell:** Ob eine Quelle Auslegungsquelle bleibt, entscheidet ihr Inhalt (`Quelle.aussenwirkung`), nicht ihr Name (`aussenwirkung_ist_verordnung`,
`erlass_ohne_aussenwirkung`). Ein Erlass mit Außenwirkung ist keine Auslegungsquelle mehr und ohne Kundmachung gesetzwidrig
(`verordnung_ohne_kundmachung_gesetzwidrig`).

## Befunde

* **Eine Auslegungsquelle hat keinen Rang** (`auslegung_ohne_rang`, `rang_nur_bei_norm`): `Grundlage.rang?` gibt nur für Normen eine Stufe
  zurück. Das ist Modellierungsentscheidung (Haralds Entscheidung vom 7. 12. 2026), kein Satz einer Rechtsquelle; belegt ist sie durch
  Art 18 Abs 1 B-VG und durch die Rechtssätze oben, soweit diese sagen, dass die Quellen nicht Gesetz geworden sind oder keine Rechtsquelle
  für das Gericht sind.
* **Sie verdrängt keine Norm und derogiert keiner** (`auslegung_siegt_nie`, `auslegung_verdraengt_keine_norm`, `auslegung_derogiert_nie`),
  und für Normen ändert die Fortsetzung nichts am Stufenbau (`norm_siegt_wie_stufenbau`).
* **Ein Erlass bindet nur das weisungsgebundene Organ, und auch das mit Ablehnungsgrund nicht** (`intern_nur_ueber_weisung`,
  `weisung_ablehnbar`, `weisungsfreies_organ_nicht_gebunden`), **nicht Gerichte und nicht Rechtsunterworfene**
  (`weder_gericht_noch_privatperson`), sofern er keine Verordnung ist.
* **Ein Erlass mit Außenwirkung ist eine Verordnung und ohne Kundmachung gesetzwidrig** (`aussenwirkung_ist_verordnung`,
  `verordnung_ohne_kundmachung_gesetzwidrig`, `weisung_braucht_keine_kundmachung`). Belegt an VfGH V 95/2021, V 243/2025, V 12/2024.
  Die Verordnung ist dann eine Norm der Stufe `verordnungBund` (`alsNorm_stufe`). Das Modell belegt das nur für Erlässe von Bundesministern.
* **Ausweis** (`gruendung_nurAuslegung_iff`, `weitere_stuetze_hebt_auf`, `mem_ausgewiesen`): Eine Annahme, die nur auf Auslegungsquellen
  beruht, wird von `ausgewiesen` aufgelistet; jede Stütze aus Wortlaut, Rechtsprechung oder Schluss aus dem Schweigen hebt das auf.

**Annahmen:** (1) `weisung`, `aussenwirkung` und `kundgemacht` sind Tatsachenparameter, das Modell prüft sie nicht am Inhalt eines
Erlasses; die Voreinstellung ist `false`, ein Erlass ohne ausdrückliche Angabe `weisung := true` ist also nur Auslegungshilfe und
bindet auch das nachgeordnete Organ im Modell nicht. (2) Eine Informationsseite oder Materialien sind nur dann „Weisung“ oder „Verordnung“, wenn man die Merkmale so setzt;
Gesetzesmaterialien sind es nie (`materialien_auslegungshilfe`). (3) Der Test auf Außenwirkung folgt dem VfGH („Inhalt des
Verwaltungsaktes“, imperativ und rechtsgestaltend); er ist dort an Erlässen von Bundesministern belegt. V 243/2025 und V 282/2021 stellen
zusätzlich darauf ab, dass der Erlass durch die Veröffentlichung im Verlautbarungsblatt des Ministeriums „ein solches Maß an Publizität
erreicht“ hat, „Eingang in die Rechtsordnung gefunden haben“; V 95/2021 (Rechtssatz) nennt das nicht.
Das Modell macht die Veröffentlichung nicht zur Voraussetzung (kein Parameter): Ein nicht veröffentlichter Erlass mit Außenwirkung
gilt im Modell trotzdem als Verordnung. (4) Die Sätze (1), (2) und (4) (`auslegung_ohne_rang`, `auslegung_siegt_nie`,
`auslegung_derogiert_nie`, `weder_gericht_noch_privatperson`) und (3) (`aussenwirkung_ist_verordnung`, `erlass_ohne_aussenwirkung`) folgen
aus den Definitionen von `Grundlage`, `bindung` und `Quelle.einordnung`; sie halten die Modellentscheidung fest und belegen das Recht
nicht. Das Recht belegen die Rechtssätze oben.

## Nicht modelliert

* Vertrauensschutz und Treu und Glauben gegenüber Auskünften und Informationsseiten der Behörde (VwGH 2003/17/0334, Rechtssatz: ein
  Verhalten der Abgabenbehörde, „auf das der Abgabepflichtige vertraut hat“, muss „eindeutig und unzweifelhaft“ zum Ausdruck gekommen sein):
  die Voraussetzungen und Folgen sind nicht modelliert; das Modell sagt nur, dass die Auskunft keinen Rang hat.
* Wirkungen von Rechtssätzen und gefestigter Rechtsprechung über den Einzelfall hinaus (siehe oben, offen), Richtlinien der Gerichte,
  Erlässe an weisungsfreie Organe, Weisungen im Einzelfall (Einzelweisung), Erlässe und Verordnungen von Landesbehörden und Gemeinden
  (Kundmachung nach Landesrecht), Satzungen und Kundmachungen der Selbstverwaltung.
* Ob ein nicht gehörig kundgemachter Erlass mit Außenwirkung bis zu seiner Aufhebung anzuwenden ist (Art 89 Abs 1 B-VG spricht von
  „gehörig kundgemachten“ Verordnungen; das Fehlerkalkül aus `Stufenbau` wird hier nicht auf ihn angewendet).
* Wie ein Gericht Materialien gewichtet (RS0008776: „gewisse Vermutung der Richtigkeit“; RS0008800: erst bei zweifelhafter Ausdrucksweise des
  Gesetzes); das Modell hält nur fest, dass sie keinen Rang haben.
* Die Auslegungsquellen der Unionsebene (Mitteilungen, Leitlinien, Empfehlungen der Kommission; Art 288 AEUV: „Die Empfehlungen und
  Stellungnahmen sind nicht verbindlich“, siehe `Grundlagen.Unionsrecht`) sind nicht in `Auslegungsart`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.Auslegungsquellen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Stufenbau

/-! ## Quellen -/

/-- Art der Auslegungsquelle. Rechtsprechung ist bewusst nicht dabei (siehe Dateikopf, `Stuetze.rechtsprechung`). -/
inductive Auslegungsart where
  /-- Erlass eines Ministeriums: intern bindend, wenn er eine Weisung ist (`Quelle.weisung`, Art 20 Abs 1 B-VG), nach außen nicht. -/
  | erlass
  /-- Richtlinie eines Ministeriums (Einkommensteuerrichtlinien, Lohnsteuerrichtlinien u. ä.). -/
  | richtlinie
  /-- Informationsseite einer Behörde (oesterreich.gv.at, usp.gv.at, bmf.gv.at). -/
  | informationsseite
  /-- Gesetzesmaterialien: Erläuterungen zur Regierungsvorlage, Ausschussberichte. -/
  | materialien
  deriving DecidableEq, Repr

/-- Eine konkrete Auslegungsquelle mit den Merkmalen, nach denen ihr Inhalt zu beurteilen ist. Alle drei Merkmale sind
    Tatsachenparameter. -/
structure Quelle where
  /-- Die Art. -/
  art : Auslegungsart
  /-- Die Quelle ist eine generelle Weisung an nachgeordnete Organe (Art 20 Abs 1 B-VG; „Verwaltungsverordnung“, § 4 Abs 1 Z 2
      BGBlG). Voreinstellung `false`: Wer einen Erlass als Weisung behandeln will, setzt `weisung := true`. -/
  weisung : Bool := false
  /-- Der Inhalt wendet sich imperativ an Rechtsunterworfene und gestaltet deren Rechtssphäre verbindlich, geht also über das
      Gesetz hinaus (VfGH V 95/2021, V 243/2025; Gegenbeispiel V 27/2024). -/
  aussenwirkung : Bool := false
  /-- Die Quelle ist im Bundesgesetzblatt II kundgemacht (§ 4 Abs 1 Z 2 BGBlG). -/
  kundgemacht : Bool := false
  deriving DecidableEq, Repr

/-- Wie eine Quelle nach ihrem Inhalt einzuordnen ist. -/
inductive Einordnung where
  /-- Auslegungshilfe: erklärt das Gesetz, bindet nicht, hat keinen Rang. -/
  | auslegungshilfe
  /-- Generelle Weisung an nachgeordnete Organe („Verwaltungsverordnung“): bindet intern (Art 20 Abs 1 B-VG). -/
  | weisung
  /-- Verordnung (materieller Verordnungsbegriff): eine Norm, keine Auslegungsquelle mehr. -/
  | verordnung
  deriving DecidableEq, Repr

/-- Einordnung nach dem Inhalt (VfGH V 95/2021: „nicht der formelle Adressatenkreis, sondern der Inhalt des Verwaltungsaktes“):
    Gesetzesmaterialien sind immer Auslegungshilfe (sie sind kein Verwaltungsakt, „nicht Gesetz geworden“, RS0008776). Sonst gilt:
    Außenwirkung macht die Quelle zur Verordnung, sonst ist sie, wenn sie an nachgeordnete Organe gerichtet ist, eine Weisung (RS0109975),
    sonst Auslegungshilfe. -/
def Quelle.einordnung (q : Quelle) : Einordnung :=
  match q.art with
  | .materialien => .auslegungshilfe
  | _ => if q.aussenwirkung then .verordnung else if q.weisung then .weisung else .auslegungshilfe

/-- Eine Verordnung ohne gehörige Kundmachung ist gesetzwidrig (VfGH V 95/2021, V 243/2025, V 12/2024; § 4 Abs 1 Z 2 BGBlG: die
    Verordnungen der Bundesminister gehören ins BGBl II). Nur für Quellen, die nach ihrem Inhalt eine Verordnung sind. -/
def Quelle.gesetzwidrigWegenKundmachung (q : Quelle) : Bool :=
  decide (q.einordnung = .verordnung) && !q.kundgemacht

/-- Ist die Quelle nach ihrem Inhalt eine Verordnung, ist sie eine Norm der Stufe `verordnungBund` (Art 18 Abs 2 B-VG; belegt
    für Erlässe von Bundesministern); sonst bleibt sie Auslegungsquelle (`none`). `kennung` und `erlass` sind Parameter. -/
def Quelle.alsNorm? (q : Quelle) (kennung : Nat) (erlass : Datum) : Option Norm :=
  if q.einordnung = .verordnung then some ⟨kennung, .verordnungBund, erlass⟩ else none

/-! ## Grundlagen einer Entscheidung: Norm oder Auslegungsquelle -/

/-- Was bei einer Entscheidung vor einem liegt: eine Norm mit Stufe oder eine Auslegungsquelle (ohne Stufe). -/
inductive Grundlage where
  /-- Eine Norm der Rechtsordnung (`Stufenbau.Norm`). -/
  | norm (n : Norm)
  /-- Eine Auslegungsquelle. -/
  | auslegung (q : Quelle)
  deriving DecidableEq, Repr

/-- Rang: nur eine Norm hat eine Stufe (Haralds Entscheidung vom 7. 12. 2026: keine Abbildung der Auslegungsquellen in `Stufe`). -/
def Grundlage.rang? : Grundlage → Option Stufe
  | .norm n => some n.stufe
  | .auslegung _ => none

/-- Fortsetzung von `Stufenbau.siegt` auf Grundlagen: zwischen zwei Normen wie dort, sonst nie (eine Auslegungsquelle ist kein
    Konfliktpartner der Derogationsregeln). -/
def Grundlage.siegt (spez : Norm → Norm → Bool) (r : Regel) : Grundlage → Grundlage → Bool
  | .norm a, .norm b => Stufenbau.siegt spez r a b
  | _, _ => false

/-- `g` verdrängt die Norm `n`: nach irgendeiner der drei Derogationsregeln geht `g` der Norm vor. -/
def Grundlage.verdraengt (spez : Norm → Norm → Bool) (g : Grundlage) (n : Norm) : Bool :=
  [Regel.superior, Regel.posterior, Regel.specialis].any fun r => Grundlage.siegt spez r g (.norm n)

/-- `g` kann die Norm `n` aufheben: nur eine Norm mit `derogationsbefugt` (Stufenbau, RS0008916), keine Auslegungsquelle. -/
def Grundlage.derogiert : Grundlage → Norm → Bool
  | .norm a, b => derogationsbefugt a.stufe b.stufe
  | .auslegung _, _ => false

/-- **Satz (1), kein Rang:** Eine Auslegungsquelle hat keine Stufe. -/
theorem auslegung_ohne_rang (q : Quelle) : (Grundlage.auslegung q).rang? = none := rfl

/-- **Satz (1), Umkehrung:** Eine Grundlage hat genau dann keine Stufe, wenn sie eine Auslegungsquelle ist. -/
theorem rang_nur_bei_norm (g : Grundlage) : g.rang? = none ↔ ∃ q, g = .auslegung q := by
  cases g with
  | norm n => simp [Grundlage.rang?]
  | auslegung q => exact ⟨fun _ => ⟨q, rfl⟩, fun _ => rfl⟩

/-- **Satz (2), Anschluss an `Stufenbau`:** Zwischen zwei Normen ist `Grundlage.siegt` gleich `Stufenbau.siegt`. -/
theorem norm_siegt_wie_stufenbau (spez : Norm → Norm → Bool) (r : Regel) (a b : Norm) :
    Grundlage.siegt spez r (.norm a) (.norm b) = Stufenbau.siegt spez r a b := rfl

/-- **Satz (2), kein Vorrang:** Eine Auslegungsquelle siegt nach keiner Derogationsregel über irgendeine Grundlage und unterliegt
    keiner. -/
theorem auslegung_siegt_nie (spez : Norm → Norm → Bool) (r : Regel) (q : Quelle) (g : Grundlage) :
    Grundlage.siegt spez r (.auslegung q) g = false ∧ Grundlage.siegt spez r g (.auslegung q) = false := by
  cases g <;> exact ⟨rfl, rfl⟩

/-- **Satz (2), verdrängt keine Norm:** Keine Auslegungsquelle verdrängt eine Norm, welche Spezialität `spez` auch gilt. -/
theorem auslegung_verdraengt_keine_norm (spez : Norm → Norm → Bool) (q : Quelle) (n : Norm) :
    Grundlage.verdraengt spez (.auslegung q) n = false := by
  simp [Grundlage.verdraengt, Grundlage.siegt]

/-- **Satz (2), derogiert nie:** Keine Auslegungsquelle kann eine Norm aufheben. -/
theorem auslegung_derogiert_nie (q : Quelle) (n : Norm) : Grundlage.derogiert (.auslegung q) n = false := rfl

/-! ## Einordnung nach dem Inhalt: Weisung oder Verordnung -/

/-- **Satz (3), Außenwirkung:** Hat ein Erlass, eine Richtlinie oder eine Informationsseite Außenwirkung, ist sie nach dem Inhalt eine
    Verordnung (materieller Verordnungsbegriff, V 95/2021, V 243/2025). Gesetzesmaterialien sind es nie. Der Satz folgt aus der Definition
    von `Quelle.einordnung`; die Veröffentlichung, auf die V 243/2025 und V 282/2021 zusätzlich abstellen, ist kein Parameter (Dateikopf,
    Annahme 3). -/
theorem aussenwirkung_ist_verordnung (q : Quelle) (h : q.art ≠ .materialien) (ha : q.aussenwirkung = true) :
    q.einordnung = .verordnung := by
  unfold Quelle.einordnung
  cases hq : q.art <;> simp_all

/-- **Satz (3), Gegenstück:** Ohne Außenwirkung ist die Quelle keine Verordnung (V 27/2024: „keine Außenwirkung für Rechtsunterworfene“;
    V 60/89: bloß Dienstpflichten der Organwalter, eine Verwaltungsverordnung). -/
theorem erlass_ohne_aussenwirkung (q : Quelle) (h : q.aussenwirkung = false) : q.einordnung ≠ .verordnung := by
  unfold Quelle.einordnung
  cases hq : q.art <;> simp [h] <;> split <;> simp

/-- Gesetzesmaterialien sind immer Auslegungshilfe. -/
theorem materialien_auslegungshilfe (q : Quelle) (h : q.art = .materialien) : q.einordnung = .auslegungshilfe := by
  simp [Quelle.einordnung, h]

/-- **Satz (3), Kundmachung:** Eine Quelle, die nach dem Inhalt eine Verordnung ist und nicht im BGBl II kundgemacht ist, ist
    gesetzwidrig (V 95/2021, V 243/2025, V 12/2024). -/
theorem verordnung_ohne_kundmachung_gesetzwidrig (q : Quelle) (h : q.art ≠ .materialien) (ha : q.aussenwirkung = true)
    (hk : q.kundgemacht = false) : q.gesetzwidrigWegenKundmachung = true := by
  have := aussenwirkung_ist_verordnung q h ha
  simp [Quelle.gesetzwidrigWegenKundmachung, this, hk]

/-- **Satz (3), Gegenstück:** Eine bloße Weisung oder Auslegungshilfe braucht keine Kundmachung und ist deswegen nie gesetzwidrig
    (§ 4 Abs 1 Z 2 BGBlG: „nicht jedoch“ die Verwaltungsverordnungen). -/
theorem weisung_braucht_keine_kundmachung (q : Quelle) (h : q.einordnung ≠ .verordnung) :
    q.gesetzwidrigWegenKundmachung = false := by
  simp [Quelle.gesetzwidrigWegenKundmachung, h]

/-- Eine Quelle ist genau dann eine Norm (`alsNorm?` ist `some`), wenn sie nach dem Inhalt eine Verordnung ist, und diese Norm hat die
    Stufe `verordnungBund`: eine Auslegungsquelle, die zur Verordnung wird, ist keine Auslegungsquelle mehr. -/
theorem alsNorm_stufe (q : Quelle) (k : Nat) (d : Datum) (n : Norm) (h : q.alsNorm? k d = some n) :
    q.einordnung = .verordnung ∧ n.stufe = .verordnungBund := by
  unfold Quelle.alsNorm? at h
  split at h
  · rename_i hv
    cases h
    exact ⟨hv, rfl⟩
  · contradiction

/-! ## Bindung -/

/-- Wen eine Auslegungsquelle binden könnte. -/
inductive Adressat where
  /-- Ein weisungsgebundenes, dem Urheber nachgeordnetes Organ (Art 20 Abs 1 B-VG). -/
  | nachgeordnetesOrgan
  /-- Ein weisungsfreies Organ (Art 20 Abs 2 B-VG). -/
  | weisungsfreiesOrgan
  /-- Ein Gericht (Art 87 Abs 1, Art 134 Abs 7 B-VG). -/
  | gericht
  /-- Eine Bürgerin oder ein Bürger, ein Unternehmen: Rechtsunterworfene. -/
  | privatperson
  deriving DecidableEq, Repr

/-- Ergebnis der Frage, ob eine Quelle bindet. -/
inductive Bindung where
  /-- Bindet über die Weisung (Art 20 Abs 1 B-VG). -/
  | bindet
  /-- Bindet nicht (Auslegungsquelle ohne Wirkung gegenüber dem Adressaten). -/
  | bindetNicht
  /-- Die Quelle ist nach dem Inhalt eine Verordnung, also eine Norm: die Frage ist keine nach einer Auslegungsquelle (`alsNorm?`). -/
  | istNorm
  deriving DecidableEq, Repr

/-- Bindung nach Art 20 Abs 1 B-VG: Ein nachgeordnetes Organ ist an eine Weisung gebunden, kann aber die Befolgung ablehnen, wenn sie
    „von einem unzuständigen Organ erteilt wurde“ (`unzustaendig`) oder „die Befolgung gegen strafgesetzliche Vorschriften verstoßen
    würde“ (`strafbar`). Alle anderen Adressaten sind nicht gebunden. Ist die Quelle eine Verordnung, ist sie eine Norm. -/
def bindung (q : Quelle) (ad : Adressat) (unzustaendig strafbar : Bool) : Bindung :=
  if q.einordnung = .verordnung then .istNorm
  else match ad with
    | .nachgeordnetesOrgan =>
      if q.einordnung = .weisung && !unzustaendig && !strafbar then .bindet else .bindetNicht
    | _ => .bindetNicht

/-- **Satz (4):** Gebunden ist nur ein weisungsgebundenes, nachgeordnetes Organ, und nur durch eine Quelle, die eine Weisung ist. -/
theorem intern_nur_ueber_weisung (q : Quelle) (ad : Adressat) (u s : Bool) (h : bindung q ad u s = .bindet) :
    ad = .nachgeordnetesOrgan ∧ q.einordnung = .weisung := by
  unfold bindung at h
  by_cases hv : q.einordnung = .verordnung
  · simp [hv] at h
  · cases ad <;> simp_all

/-- **Satz (4), Ablehnungsgrund:** Bei einem unzuständig erteilten oder strafrechtswidrigen Befehl bindet die Weisung das nachgeordnete
    Organ im Modell nicht; der Wortlaut (Art 20 Abs 1 Satz 3 B-VG) sagt, das Organ „kann die Befolgung […] ablehnen“. -/
theorem weisung_ablehnbar (q : Quelle) (u s : Bool) (h : u = true ∨ s = true) (hv : q.einordnung ≠ .verordnung) :
    bindung q .nachgeordnetesOrgan u s = .bindetNicht := by
  rcases h with h | h <;> simp [bindung, hv, h]

/-- **Satz (4), weisungsfreie Organe:** Ein weisungsfreies Organ ist nicht gebunden (Art 20 Abs 1: „soweit in Gesetzen gemäß Abs. 2
    nicht anderes bestimmt ist“). -/
theorem weisungsfreies_organ_nicht_gebunden (q : Quelle) (u s : Bool) (hv : q.einordnung ≠ .verordnung) :
    bindung q .weisungsfreiesOrgan u s = .bindetNicht := by
  simp [bindung, hv]

/-- **Satz (4), weder Gerichte noch Rechtsunterworfene:** Eine Quelle, die keine Verordnung ist, bindet weder ein Gericht (Art 87 Abs 1
    B-VG; VwGH 97/15/0005: keine beachtliche Rechtsquelle) noch eine Privatperson (VwGH 97/15/0005: „Erlässe der Finanzverwaltung
    begründen keine Rechte und Pflichten der Steuerpflichtigen“; V 60/89). -/
theorem weder_gericht_noch_privatperson (q : Quelle) (u s : Bool) (hv : q.einordnung ≠ .verordnung) :
    bindung q .gericht u s = .bindetNicht ∧ bindung q .privatperson u s = .bindetNicht := by
  simp [bindung, hv]

/-! ## Stütze einer Modellannahme -/

/-- Worauf sich eine Annahme des Modells stützt. -/
inductive Stuetze where
  /-- Wortlaut einer Bestimmung (RIS). -/
  | wortlaut
  /-- Eine Entscheidung oder ein Rechtssatz (nicht Auslegungsquelle, siehe Dateikopf). -/
  | rechtsprechung
  /-- Nur eine Auslegungsquelle (Erlass, Richtlinie, Informationsseite, Materialien). -/
  | auslegung (a : Auslegungsart)
  /-- Schluss aus dem Schweigen des Gesetzes. -/
  | schweigen
  deriving DecidableEq, Repr

/-- Eine Stütze ist eine Auslegungsquelle. -/
def Stuetze.istAuslegung : Stuetze → Bool
  | .auslegung _ => true
  | _ => false

/-- Eine Annahme des Modells mit ihren Stützen. -/
structure Annahme where
  /-- Kurze Bezeichnung (Modul, Aussage). -/
  bezeichnung : String
  /-- Die Stützen. -/
  stuetzen : List Stuetze
  deriving DecidableEq, Repr

/-- Wie tragfähig die Stützen einer Annahme sind. -/
inductive Gruendung where
  /-- Keine Stütze angegeben. -/
  | ungestuetzt
  /-- Alle Stützen sind Auslegungsquellen ohne Rang: die Annahme ist als solche auszuweisen. -/
  | nurAuslegung
  /-- Mindestens eine Stütze ist Wortlaut, Rechtsprechung oder Schluss aus dem Schweigen. -/
  | nichtNurAuslegung
  deriving DecidableEq, Repr

/-- Gründung einer Annahme. -/
def Annahme.gruendung (a : Annahme) : Gruendung :=
  if a.stuetzen.isEmpty then .ungestuetzt
  else if a.stuetzen.all Stuetze.istAuslegung then .nurAuslegung
  else .nichtNurAuslegung

/-- Dieselbe Annahme mit einer weiteren Stütze. -/
def Annahme.mit (a : Annahme) (s : Stuetze) : Annahme := { a with stuetzen := s :: a.stuetzen }

/-- Die Bezeichnungen aller Annahmen, die nur auf Auslegungsquellen beruhen (der Ausweis). -/
def ausgewiesen (as : List Annahme) : List String :=
  (as.filter fun a => decide (a.gruendung = .nurAuslegung)).map Annahme.bezeichnung

/-- **Satz (5), Erkennung:** Eine Annahme beruht genau dann nur auf Auslegungsquellen, wenn sie mindestens eine Stütze hat und jede
    Stütze eine Auslegungsquelle ist. -/
theorem gruendung_nurAuslegung_iff (a : Annahme) :
    a.gruendung = .nurAuslegung ↔ a.stuetzen ≠ [] ∧ ∀ s ∈ a.stuetzen, s.istAuslegung = true := by
  unfold Annahme.gruendung
  cases hs : a.stuetzen with
  | nil => simp
  | cons x xs => simp_all

/-- **Satz (5), Ausweis:** Eine Annahme wird genau dann ausgewiesen, wenn sie in der Liste steht und nur auf Auslegungsquellen beruht. -/
theorem mem_ausgewiesen (as : List Annahme) (b : String) :
    b ∈ ausgewiesen as ↔ ∃ a ∈ as, a.bezeichnung = b ∧ a.gruendung = .nurAuslegung := by
  simp only [ausgewiesen, List.mem_map, List.mem_filter, decide_eq_true_eq]
  constructor
  · rintro ⟨a, ⟨h1, h2⟩, h3⟩; exact ⟨a, h1, h3, h2⟩
  · rintro ⟨a, h1, h3, h2⟩; exact ⟨a, ⟨h1, h2⟩, h3⟩

/-- **Satz (5), eine Stütze hebt auf:** Kommt zu einer Annahme eine Stütze, die keine Auslegungsquelle ist (Wortlaut, Rechtsprechung,
    Schweigen), beruht sie nicht mehr nur auf Auslegungsquellen. -/
theorem weitere_stuetze_hebt_auf (a : Annahme) (s : Stuetze) (hs : s.istAuslegung = false) :
    (a.mit s).gruendung = .nichtNurAuslegung := by
  simp [Annahme.gruendung, Annahme.mit, hs]

/-- **Satz (5), Auslegung ändert nichts:** Kommt zu einer Annahme, die nur auf Auslegungsquellen beruht, eine weitere Auslegungsquelle,
    beruht sie weiter nur darauf. -/
theorem weitere_auslegung_aendert_nichts (a : Annahme) (x : Auslegungsart) (h : a.gruendung = .nurAuslegung) :
    (a.mit (.auslegung x)).gruendung = .nurAuslegung := by
  rw [gruendung_nurAuslegung_iff] at h ⊢
  obtain ⟨_, h2⟩ := h
  refine ⟨by simp [Annahme.mit], ?_⟩
  intro s hs
  simp only [Annahme.mit, List.mem_cons] at hs
  rcases hs with rfl | hs
  · rfl
  · exact h2 s hs

/-! ## Beispiele und Nicht-Leerheit -/

/-- Ein Erlass an die Finanzämter: generelle Weisung, ohne Außenwirkung, nicht kundgemacht. -/
def erlassAnFinanzaemter : Quelle := { art := .erlass, weisung := true }

/-- Ein Erlass mit Außenwirkung, nicht im BGBl II kundgemacht (nach dem Muster V 95/2021). -/
def erlassMitAussenwirkung : Quelle := { art := .erlass, weisung := true, aussenwirkung := true }

/-- Derselbe Erlass, im BGBl II kundgemacht. -/
def erlassKundgemacht : Quelle := { erlassMitAussenwirkung with kundgemacht := true }

/-- Eine Informationsseite eines Ministeriums. -/
def informationsseiteMinisterium : Quelle := { art := .informationsseite }

/-- Erläuterungen zur Regierungsvorlage. -/
def erlaeuterungenRV : Quelle := { art := .materialien }

/-- Eine Norm zum Vergleich: ein Bundesgesetz. -/
def bundesgesetzBsp : Norm := ⟨1, .bundesgesetz, ⟨2020, 1, 1⟩⟩

/-- Ein Bundesverfassungsgesetz zum Vergleich. -/
def verfassungBsp : Norm := ⟨2, .bundesverfassung, ⟨1990, 1, 1⟩⟩

/-- Nicht-Leerheit der Sätze (1) und (2): Zwei Normen haben Rang, siegen und derogieren (Verfassung über Gesetz); der Erlass hat
    keinen Rang und nichts davon. -/
example :
    (Grundlage.norm bundesgesetzBsp).rang? = some .bundesgesetz ∧
    (Grundlage.auslegung erlassAnFinanzaemter).rang? = none ∧
    Grundlage.siegt spezBsp .superior (.norm verfassungBsp) (.norm bundesgesetzBsp) = true ∧
    Grundlage.siegt spezBsp .superior (.auslegung erlassAnFinanzaemter) (.norm bundesgesetzBsp) = false ∧
    Grundlage.verdraengt spezBsp (.norm verfassungBsp) bundesgesetzBsp = true ∧
    Grundlage.verdraengt spezBsp (.auslegung erlassAnFinanzaemter) bundesgesetzBsp = false ∧
    Grundlage.derogiert (.norm verfassungBsp) bundesgesetzBsp = true ∧
    Grundlage.derogiert (.auslegung erlassAnFinanzaemter) bundesgesetzBsp = false := by
  decide

/-- Nicht-Leerheit der Sätze (3): Einordnung (alle drei Ausgänge), Kundmachung (beide Ausgänge), `alsNorm?` (beide Ausgänge). -/
example :
    erlassAnFinanzaemter.einordnung = .weisung ∧
    erlassMitAussenwirkung.einordnung = .verordnung ∧
    informationsseiteMinisterium.einordnung = .auslegungshilfe ∧
    erlaeuterungenRV.einordnung = .auslegungshilfe ∧
    erlassMitAussenwirkung.gesetzwidrigWegenKundmachung = true ∧
    erlassKundgemacht.gesetzwidrigWegenKundmachung = false ∧
    erlassAnFinanzaemter.gesetzwidrigWegenKundmachung = false ∧
    (erlassMitAussenwirkung.alsNorm? 7 ⟨2018, 9, 12⟩).map (·.stufe) = some .verordnungBund ∧
    erlassAnFinanzaemter.alsNorm? 7 ⟨2018, 9, 12⟩ = none := by
  decide

/-- Nicht-Leerheit des Satzes (4): jeder Ausgang von `bindung`. Der Erlass bindet das nachgeordnete Organ (Finanzamt), nicht, wenn
    die Befolgung strafbar wäre, nicht das weisungsfreie Organ, nicht das Gericht, nicht die Steuerpflichtige; ein Erlass mit
    Außenwirkung ist eine Norm. -/
example :
    bindung erlassAnFinanzaemter .nachgeordnetesOrgan false false = .bindet ∧
    bindung erlassAnFinanzaemter .nachgeordnetesOrgan false true = .bindetNicht ∧
    bindung erlassAnFinanzaemter .nachgeordnetesOrgan true false = .bindetNicht ∧
    bindung erlassAnFinanzaemter .weisungsfreiesOrgan false false = .bindetNicht ∧
    bindung erlassAnFinanzaemter .gericht false false = .bindetNicht ∧
    bindung erlassAnFinanzaemter .privatperson false false = .bindetNicht ∧
    bindung informationsseiteMinisterium .nachgeordnetesOrgan false false = .bindetNicht ∧
    bindung erlassMitAussenwirkung .privatperson false false = .istNorm := by
  decide

/-- Annahme: Die mündliche Erklärung, die Angehörige als Boten überbringen, zählt als Erklärung der oder des Verstorbenen
    (`OTPG.Verstorbene`): gestützt nur auf eine Informationsseite. -/
def botenBeispiel : Annahme :=
  { bezeichnung := "Boten-Erklärung zählt", stuetzen := [.auslegung .informationsseite] }

/-- Annahme: Angehörige können nicht selbst widersprechen: Wortlaut, Schweigen, Materialien und Informationsseite. -/
def angehoerigeBeispiel : Annahme :=
  { bezeichnung := "Angehörige ohne Wirkung",
    stuetzen := [.wortlaut, .schweigen, .auslegung .materialien, .auslegung .informationsseite] }

/-- Annahme ohne jede Stütze. -/
def ohneStuetzeBeispiel : Annahme := { bezeichnung := "ohne Stütze", stuetzen := [] }

/-- Annahme mit Rechtsprechung (eine Entscheidung ist keine Auslegungsquelle). -/
def mitRechtsprechungBeispiel : Annahme :=
  { bezeichnung := "mit Entscheidung", stuetzen := [.rechtsprechung, .auslegung .richtlinie] }

/-- Nicht-Leerheit des Satzes (5): jeder Ausgang von `gruendung`, und `ausgewiesen` listet genau die Annahme, die nur auf einer
    Auslegungsquelle beruht. -/
example :
    botenBeispiel.gruendung = .nurAuslegung ∧
    angehoerigeBeispiel.gruendung = .nichtNurAuslegung ∧
    mitRechtsprechungBeispiel.gruendung = .nichtNurAuslegung ∧
    ohneStuetzeBeispiel.gruendung = .ungestuetzt ∧
    ausgewiesen [botenBeispiel, angehoerigeBeispiel, ohneStuetzeBeispiel, mitRechtsprechungBeispiel]
      = ["Boten-Erklärung zählt"] := by
  decide

end AustrianLawLean.Grundlagen.Auslegungsquellen
