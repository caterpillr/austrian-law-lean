import AustrianLawLean.MRG.Uebergang5Milg
import AustrianLawLean.Grundlagen.Kuendigungstermin
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wohnungsmietvertrag: Prüfung gegen MRG, ABGB, KSchG und OGH-Rechtsprechung

Fassung: RIS, geltende Fassung am 3. Dezember 2026.
* MRG: § 1 (NOR40105099), § 3 (NOR40167127), § 16b (NOR40118719), § 21 (NOR40008322),
  § 29 (NOR40273695, in Kraft seit 1. Jänner 2026), § 30 (NOR40026135).
* ABGB: § 879 (NOR12018602), § 1096 (NOR12018825), § 1109 (NOR12018838).
* KSchG: § 6 (NOR40274264, in Kraft seit 1. Jänner 2026).

§ 1 Abs 4 MRG (Auszug, Teilanwendungsbereich): „Die §§ 14, 16b, 29 bis 36, 45, 46 und 49, nicht jedoch
die übrigen Bestimmungen des I. und II. Hauptstückes, gelten für [u. a. nach dem 30. Juni 1953 ohne
öffentliche Mittel neu errichtete Gebäude, Dachbodenausbauten ab 2002, Eigentumswohnungen in nach dem
8. Mai 1945 errichteten Gebäuden].“

§ 3 Abs 2 Z 2a MRG: „Die Erhaltung im Sinn des Abs. 1 umfaßt: […] 2a. die Arbeiten, die zur Erhaltung
von mitvermieteten Heizthermen, mitvermieteten Warmwasserboilern und sonstigen mitvermieteten
Wärmebereitungsgeräten in den Mietgegenständen des Hauses erforderlich sind;“

§ 16b Abs 1 und 2 MRG (Auszug): „Wenn die Kaution dem Vermieter nicht ohnehin bereits in Gestalt eines
Sparbuchs, sondern als Geldbetrag übergeben wird, hat sie der Vermieter auf einem Sparbuch fruchtbringend
zu veranlagen […]. Nach Ende des Mietvertrags hat der Vermieter dem Mieter die Kaution samt den aus
ihrer Veranlagung erzielten Zinsen unverzüglich zurückzustellen […].“

§ 29 Abs 1 Z 3, Abs 2 und Abs 3 lit a MRG (Fassung seit 1. Jänner 2026): „(1) Der Mietvertrag wird
aufgelöst […] 3. durch Ablauf der vereinbarten Vertragsdauer, jedoch nur wenn a) im Haupt- oder
Untermietvertrag schriftlich vereinbart wurde, dass er durch den Ablauf der bedungenen Zeit erlischt, und
b) bei Wohnungen die ursprünglich vereinbarte Vertragsdauer oder die Verlängerung der Vertragsdauer
(Abs. 4) jeweils mindestens fünf Jahre oder, sofern der Vermieter zum Zeitpunkt der Befristung kein
Unternehmer im Sinn des Konsumentenschutzgesetzes […] war, mindestens drei Jahre beträgt […].
(2) Im Fall eines nach Abs. 1 Z 3 befristeten Haupt- oder Untermietvertrags über eine Wohnung hat der
Mieter nach Ablauf eines Jahres der ursprünglich vereinbarten oder verlängerten Dauer des
Mietverhältnisses das unverzichtbare und unbeschränkbare Recht, den Mietvertrag vor Ablauf der bedungenen
Zeit jeweils zum Monatsletzten gerichtlich oder schriftlich unter Einhaltung einer dreimonatigen
Kündigungsfrist zu kündigen.
(3) a) Mietverträge auf bestimmte Zeit, deren Ablauf wegen eines Verstoßes gegen die Regelungen des
Abs. 1 Z 3 oder des Abs. 4 nicht durchgesetzt werden kann, gelten als auf unbestimmte Zeit abgeschlossen
oder erneuert.“

§ 29 Abs 1 Z 3 lit b MRG in der Fassung bis 31. Dezember 2025 (`NOR40105102`): „bei Wohnungen die
ursprünglich vereinbarte Vertragsdauer oder die Verlängerung der Vertragsdauer (Abs. 4) jeweils mindestens
drei Jahre beträgt“. § 49k Abs 4 MRG (`NOR40273697`): „§ 29 in der Fassung des 5. Mietrechtlichen
Inflationslinderungsgesetzes, BGBl. I Nr. 114/2025, ist auf Mietverträge anzuwenden, die nach dem 31.
Dezember 2025 geschlossen oder vertraglich oder gesetzlich erneuert werden; für vor dem 1. Jänner 2026
vereinbarte Befristungen bleibt die bisherige Rechtslage weiter anwendbar.“

§ 30 Abs 3 Satz 1 MRG: „Eine Vereinbarung, wonach dem Vermieter das Kündigungsrecht unbeschränkt oder
in einem weiteren als dem vorstehend bestimmten Maß zustehen soll, ist rechtsunwirksam.“

§ 1096 Abs 1 Satz 2 und 3 ABGB: „Ist das Bestandstück bei der Übergabe derart mangelhaft oder wird es
während der Bestandzeit ohne Schuld des Bestandnehmers derart mangelhaft, daß es zu dem bedungenen
Gebrauche nicht taugt, so ist der Bestandnehmer für die Dauer und in dem Maße der Unbrauchbarkeit von der
Entrichtung des Zinses befreit. Auf diese Befreiung kann bei der Miete unbeweglicher Sachen im voraus
nicht verzichtet werden.“

§ 879 Abs 3 ABGB: „Eine in Allgemeinen Geschäftsbedingungen oder Vertragsformblättern enthaltene
Vertragsbestimmung, die nicht eine der beiderseitigen Hauptleistungen festlegt, ist jedenfalls nichtig,
wenn sie unter Berücksichtigung aller Umstände des Falles einen Teil gröblich benachteiligt.“

§ 6 Abs 1 Z 5, Abs 2 Z 4 und Abs 3 KSchG (Fassung seit 1. Jänner 2026, Auszug): „(1) Für den Verbraucher
sind besonders solche Vertragsbestimmungen […] jedenfalls nicht verbindlich, nach denen […] 5. dem
Unternehmer auf sein Verlangen für seine Leistung ein höheres als das bei der Vertragsschließung
bestimmte Entgelt zusteht, es sei denn, daß der Vertrag bei Vorliegen der vereinbarten Voraussetzungen
für eine Entgeltänderung auch eine Entgeltsenkung vorsieht […].
(2) […] 4. dem Unternehmer […] für seine innerhalb von zwei Monaten nach der Vertragsschließung zu
erbringende Leistung ein höheres als das ursprünglich bestimmte Entgelt zusteht, es sei denn, es handelt
sich um ein Dauerschuldverhältnis, das darauf angelegt ist, dass die Leistung des Unternehmers nicht
innerhalb von zwei Monaten nach der Vertragsschließung vollständig zu erbringen ist;
(3) Eine in Allgemeinen Geschäftsbedingungen oder Vertragsformblättern enthaltene Vertragsbestimmung ist
unwirksam, wenn sie unklar oder unverständlich abgefaßt ist.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0112243** (7Ob179/99w; 1Ob150/25b u. a., `ECLI:AT:OGH0002:1999:RS0112243`): Wirksame
  Befristung verlangt Schriftform (beiderseitige Unterfertigung eines bestimmten Endtermins).
* **OGH RS0020760** (1Ob152/70; 6Ob104/09a; 6Ob67/25h u. a., `ECLI:AT:OGH0002:1970:RS0020760`): Der
  Bestandnehmer muss für gewöhnliche Abnutzung durch vertragsmäßigen Gebrauch nicht aufkommen; sie ist
  im Mietzins abgegolten (Grundlage der Klauselkontrolle gegen pauschale Endrenovierungs- und
  Ausmalpflichten in Vertragsformblättern nach § 879 Abs 3 ABGB).
* **OGH RS0115215** (4Ob28/01y; 1Ob2/26i u. a., `ECLI:AT:OGH0002:2001:RS0115215`): Eine Bestimmung in AGB für
  Verbrauchergirokonten, wonach Konditionen geändert werden können, wenn sich die zugrundeliegenden Kosten
  ändern, ist unzulässig, weil sie keine Verpflichtung der Bank zur Entgeltsenkung vorsieht. Der Satz ist an
  einer Kostenklausel gebildet; die Zweiseitigkeit von Preisgleitklauseln verlangt allgemein **OGH RS0121395**
  (2Ob142/06f u. a.) und der Wortlaut von § 6 Abs 1 Z 5 KSchG („auch eine Entgeltsenkung“). Ein Rechtssatz
  zu einer Wertsicherung nur nach oben im Mietvertrag wurde nicht gefunden (Lesart des Wortlauts).
* **OGH RS0134743** (9Ob4/23p, `ECLI:AT:OGH0002:2024:RS0134743`): Im Teilanwendungsbereich ist die
  Überwälzung der Therme (WRN 2015, Art 4 § 1) nichtig; die Prüfung meldet sie daher in Voll- und
  Teilanwendungsbereich.
* **OGH RS0135478** (10Ob15/25s; 6Ob67/25h, `ECLI:AT:OGH0002:2025:RS0135478`): Auf
  Dauerschuldverhältnisse wie Mietverträge ist § 6 Abs 2 Z 4 KSchG (Zweimonatsregel) nicht anwendbar —
  inzwischen seit 1. Jänner 2026 auch ausdrücklich im Gesetzestext verankert.
* **OGH RS0134671** (5Ob51/23w, `ECLI:AT:OGH0002:2024:RS0134671`): Die Thermen-Erhaltungspflicht des
  Vermieters (§ 3 Abs 2 Z 2a MRG) ist weit auszulegen.
* **OGH RS0133070** (6Ob234/19h, `ECLI:AT:OGH0002:2020:RS0133070`): Der Mieter hat Anspruch auf
  Rechnungslegung über die fruchtbringende Veranlagung der Kaution und die Zinsen (§ 16b MRG).
* **OGH RS0112440** (5Ob224/99y; 3Ob268/09x, `ECLI:AT:OGH0002:1999:RS0112440`): Die Überwälzung von
  Vertragserrichtungskosten auf den Mieter ist im MRG-Vollanwendungsbereich unzulässig.

* **OGH RS0134890** (6Ob68/24d, `ECLI:AT:OGH0002:2024:RS0134890`): Das Kündigungsrecht des Mieters nach
  § 29 Abs 2 MRG ist weder verzichtbar noch beschränkbar.
* **OGH RS0134093** (8Ob79/22h, `ECLI:AT:OGH0002:2022:RS0134093`, Entscheidung am 29. Dezember 2026 im
  Volltext gelesen): Kündigt der Mieter vor Ablauf des ersten Jahres, endet der Vertrag zum
  frühestmöglichen Zeitpunkt (§ 33 Abs 1 MRG analog), bei monatlicher Kündigung also frühestens nach
  16 Monaten.
* **OGH RS0109759** (`ECLI:AT:OGH0002:1998:RS0109759`): Ist die Befristung nicht durchsetzbar, bleiben die
  Parteien doch bis zum vereinbarten Ende an den Ausschluss der ordentlichen Kündigung gebunden, wenn keine
  vorzeitige Kündigung vereinbart ist.
* **OGH RS0032952** (`ECLI:AT:OGH0002:1992:RS0032952`): Eine eindeutige Ablehnung der Erneuerung, die im
  unmittelbaren zeitlichen Zusammenhang mit dem Ablauf zugeht, verhindert die stillschweigende Erneuerung.

## Befunde

* **Neue Mindestbefristung seit 1. Jänner 2026 (§ 29 Abs 1 Z 3 lit b MRG):** Für Unternehmer-Vermieter
  gilt bei Wohnungen im MRG-Voll- und Teilanwendungsbereich nun eine Mindestdauer von **5 Jahren
  (60 Monaten)** statt bisher 3 Jahren; nur private Vermieter (Nicht-Unternehmer) dürfen weiterhin auf
  **3 Jahre (36 Monate)** befristen (`unternehmer_fuenf_jahre_privat_drei_jahre`). Ein 4-Jahres-Vertrag
  ist daher beim privaten Vermieter wirksam befristet, beim gewerblichen Vermieter aber unbefristet!
* **Anwendungsbereich entscheidet fast alles:** Je nachdem, ob der Vertrag im MRG-Vollanwendungsbereich,
  im Teilanwendungsbereich (§ 1 Abs 4) oder in der Vollausnahme (§ 1 Abs 2, reines ABGB) liegt, greifen
  ganz unterschiedliche Klauselverbote. Nur das Verbot des Vorausverzichts auf Zinsminderung (§ 1096 Abs 1
  Satz 3 ABGB) gilt in *allen* drei Bereichen zwingend (`zinsminderungsverzicht_immer_unwirksam`).
* **KSchG-Novelle & OGH 2026 bei der Wertsicherung:** Die 2-Monats-Regel des § 6 Abs 2 Z 4 KSchG greift
  bei Mietverträgen als Dauerschuldverhältnissen nicht (RS0135478), wohl aber zwingend die
  **Zweiseitigkeit** nach § 6 Abs 1 Z 5 KSchG (RS0115215): Eine Wertsicherung nur nach oben ist im
  Verbrauchergeschäft unwirksam (`einseitige_wertsicherung_im_verbrauchergeschaeft_unwirksam`).
* **Vor 2026 geschlossene Befristungen:** Für sie genügen weiter drei Jahre, auch beim Unternehmer
  (`befristung_vor_2026_genuegen_drei_jahre`).
* **Unwirksame Befristung vernichtet den Vertrag nicht:** Nach § 29 Abs 3 lit a MRG bleibt der Vertrag
  aufrecht, gilt aber als **auf unbestimmte Zeit abgeschlossen** (`giltAlsUnbefristet`,
  `zu_kurze_befristung_wird_unbefristet`).

## Nicht modelliert

* Mietzinsobergrenzen im Vollanwendungsbereich (§ 16 MRG, Richtwertmietzins, Kategoriebeträge,
  Lagezuschlag, Befristungsabschlag) und das 5. MILG / Mietpreisbremsen im Detail.
* Die einzelnen Kündigungsgründe des § 30 Abs 2 MRG und die genaue Zuordnung eines Gebäudes zum
  Voll-, Teil- oder Ausnahmebereich des § 1 MRG (diese Einordnung ist Parameter `bereich`).
* Im Einzelfall ausgehandelte Klauseln im Voll- oder Teilanwendungsbereich jenseits von Formblättern
  (im Modell durch `formblatt : Bool` für § 879 Abs 3 ABGB und § 6 Abs 3 KSchG gesteuert).

* § 29 Abs 2: Frist bei verlängertem Vertrag (ob das erste Jahr neu zu laufen beginnt) und die
  gerichtliche Aufkündigung; Abs 4 nur über die Mindestdauer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 16b, 21, 29, 30 MRG, §§ 879, 1096, 1109 ABGB, § 6 KSchG, sieben OGH-Rechtssätze | `unternehmer_fuenf_jahre_privat_drei_jahre`, `zinsminderungsverzicht_immer_unwirksam`, `pauschale_ausmalpflicht_im_formblatt_nichtig`, `einseitige_wertsicherung_im_verbrauchergeschaeft_unwirksam`

namespace AustrianLawLean.MRG.Mietvertrag

/-- Anwendungsbereich des Mietrechtsgesetzes (§ 1 MRG). -/
inductive Anwendungsbereich
  /-- Vollanwendungsbereich (§ 1 Abs 1 MRG: z. B. Altbau vor 1945/1953 mit mehr als 2 Objekten). -/
  | voll
  /-- Teilanwendungsbereich (§ 1 Abs 4 MRG: §§ 14, 16b, 29–36, 45, 46, 49 gelten). -/
  | teil
  /-- Vollausnahme (§ 1 Abs 2 MRG: z. B. Ein- oder Zweifamilienhaus; es gilt ABGB und ggf. KSchG). -/
  | ausnahme
  deriving DecidableEq, Repr

/-- Gilt für diesen Bereich der Kündigungs- und Befristungsschutz (§§ 16b, 29, 30 MRG)? -/
def Anwendungsbereich.hatMrgSchutz : Anwendungsbereich → Bool
  | .voll | .teil => true
  | .ausnahme => false

/-- Regelung der Vertragsdauer. -/
inductive Vertragsdauer
  /-- Unbefristeter Mietvertrag. -/
  | unbefristet
  /-- Befristeter Mietvertrag: Dauer in Monaten, Schriftlichkeit (§ 29 Abs 1 Z 3 lit a, RS0112243),
      vereinbarter Kündigungsverzicht des Mieters in Monaten (§ 29 Abs 2: höchstens 12), und
      Kündigungsfrist des Mieters in Monaten (§ 29 Abs 2: höchstens 3). -/
  | befristet (dauerMonate : Nat) (schriftlich : Bool)
      (mieterKuendigungsverzichtMonate : Nat) (mieterKuendigungsfristMonate : Nat)
  deriving DecidableEq, Repr

/-- Kautionsregelung (§ 16b MRG). -/
structure Kautionsregelung where
  /-- Betrag in ganzen Monatsmieten (im Modell nur zur Dokumentation; 0 = keine Kaution). -/
  monatsmieten : Nat
  /-- Wird eine Barkaution fruchtbringend veranlagt und samt Zinsen zurückgestellt (§ 16b Abs 1–2)? -/
  fruchtbringendMitZinsen : Bool
  deriving DecidableEq, Repr

/-- Wertsicherungsregelung (§ 6 Abs 1 Z 5 KSchG, OGH RS0115215). -/
inductive Wertsicherung
  /-- Keine Wertsicherung vereinbart. -/
  | keine
  /-- Zweiseitige Wertsicherung (Erhöhung und Senkung nach objektivem Index, etwa VPI). -/
  | zweiseitig
  /-- Einseitige Wertsicherung (nur Erhöhung, keine Senkung bei Indexrückgang). -/
  | nurNachOben
  deriving DecidableEq, Repr

/-- Pflichtbestandteile und typische Klauseln eines Wohnungsmietvertrags. -/
structure Wohnungsmietvertrag where
  bereich : Anwendungsbereich
  /-- Tag des Abschlusses oder der letzten (vertraglichen oder gesetzlichen) Erneuerung der Befristung; er
      entscheidet nach § 49k Abs 4 MRG über die Fassung des § 29. -/
  abschluss : Grundlagen.Datum
  /-- Ist der Vermieter Unternehmer im Sinn des KSchG (entscheidet u. a. über 5 vs. 3 Jahre
      Mindestbefristung nach § 29 Abs 1 Z 3 lit b MRG ab 2026 und über die Anwendung des KSchG)? -/
  vermieterUnternehmer : Bool
  /-- Ist der Mieter Verbraucher im Sinn des KSchG? -/
  mieterVerbraucher : Bool
  /-- Stammt der Vertrag aus einem Vertragsformblatt oder AGB (§ 879 Abs 3 ABGB, § 6 Abs 3 KSchG)? -/
  formblatt : Bool
  /-- Essentialia: Bezeichnung des Mietobjekts (§ 1090 ABGB). -/
  mietobjekt : Option String
  /-- Essentialia: vereinbarter monatlicher Mietzins in Cent (§ 1090 ABGB). -/
  mietzinsCent : Option Nat
  /-- Regelung der Dauer (unbefristet oder befristet). -/
  dauer : Option Vertragsdauer
  /-- Optionale Kaution (§ 16b MRG). -/
  kaution : Option Kautionsregelung
  /-- Wertsicherungsklausel. -/
  wertsicherung : Wertsicherung
  /-- Schließt der Vertrag den Kündigungsschutz des Vermieters aus (unbeschränktes Kündigungsrecht
      ohne wichtigen Grund, § 30 Abs 3 MRG)? -/
  vermieterKuendigungUnbeschraenkt : Bool
  /-- Überwälzt der Vertrag die Erhaltung einer mitvermieteten Heiztherme oder eines Warmwasserboilers
      auf den Mieter (§ 3 Abs 2 Z 2a MRG, OGH RS0134671)? -/
  thermeErhaltungAufMieter : Bool
  /-- Überwälzt der Vertrag Kosten außerhalb des taxativen Betriebskostenkatalogs des § 21 MRG
      (etwa Reparaturrücklage oder allgemeine Instandhaltung)? -/
  fremdeBetriebskostenUeberwaelzt : Bool
  /-- Überwälzt der Vertrag Vertragserrichtungskosten auf den Mieter (OGH RS0112440)? -/
  vertragserrichtungskostenAufMieter : Bool
  /-- Verzichtet der Mieter im Voraus auf die Zinsminderung bei Unbrauchbarkeit (§ 1096 Abs 1 Satz 3
      ABGB)? -/
  verzichtAufZinsminderung : Bool
  /-- Enthält der Vertrag eine pauschale Endrenovierungs- oder Ausmalpflicht bei Rückstellung ohne
      sachliche Rechtfertigung (OGH RS0020760, § 879 Abs 3 ABGB)? -/
  pauschaleAusmalpflicht : Bool
  /-- Enthält der Vertrag unklare oder unverständliche Formblattklauseln (§ 6 Abs 3 KSchG, Parameter)? -/
  intransparenteKlausel : Bool
  deriving DecidableEq, Repr

/-- Ein konkret festgestellter Mangel eines Wohnungsmietvertrags. -/
inductive Mangel
  /-- Essentialium fehlt: Mietobjekt nicht bestimmt (§ 1090 ABGB). -/
  | fehltMietobjekt
  /-- Essentialium fehlt: Mietzins nicht bestimmt (§ 1090 ABGB). -/
  | fehltMietzins
  /-- Vertragsdauer fehlt. -/
  | fehltDauer
  /-- § 29 Abs 1 Z 3 lit a MRG, OGH RS0112243: Befristung unwirksam (nicht schriftlich vereinbart);
      der Mietvertrag bleibt gültig und gilt nach § 29 Abs 3 lit a als unbefristet. -/
  | befristungNichtSchriftlich
  /-- § 29 Abs 1 Z 3 lit b MRG (Fassung seit 1.1.2026): Befristung unwirksam (Mindestdauer von
      60 Monaten bei Unternehmer-Vermieter bzw. 36 Monaten bei Privatvermieter unterschritten);
      der Mietvertrag bleibt gültig und gilt nach § 29 Abs 3 lit a als unbefristet. -/
  | befristungZuKurz
  /-- § 29 Abs 2 MRG: Unverzichtbares Mieterkündigungsrecht bei Befristung (nach 1 Jahr mit 3 Monaten
      Frist) unzulässig eingeschränkt. -/
  | mieterKuendigungsrechtEingeschraenkt
  /-- § 30 Abs 3 MRG: Unbeschränktes Vermieter-Kündigungsrecht rechtsunwirksam. -/
  | vermieterKuendigungUnzulaessig
  /-- § 16b MRG, OGH RS0133070: Kaution nicht fruchtbringend veranlagt oder ohne Zinsrückstellung. -/
  | kautionNichtFruchtbringend
  /-- § 3 Abs 2 Z 2a MRG, OGH RS0134671: Erhaltung mitvermieteter Wärmebereitungsgeräte (Therme)
      unzulässig auf Mieter überwälzt. -/
  | thermeUeberwaelzungUnzulaessig
  /-- § 21 MRG: Kosten außerhalb des taxativen Betriebskostenkatalogs überwälzt. -/
  | betriebskostenAusserhalbKatalog
  /-- OGH RS0112440: Vertragserrichtungskosten im MRG-Vollanwendungsbereich unzulässig überwälzt. -/
  | vertragserrichtungskostenUnzulaessig
  /-- § 1096 Abs 1 Satz 3 ABGB: Vorausverzicht auf Zinsminderung bei unbeweglichen Sachen nichtig. -/
  | zinsminderungsverzichtUnwirksam
  /-- § 879 Abs 3 ABGB, OGH RS0020760: Pauschale Ausmalpflicht im Formblatt gröblich benachteiligend. -/
  | pauschaleAusmalpflichtNichtig
  /-- § 6 Abs 1 Z 5 KSchG, OGH RS0115215: Einseitige Wertsicherung (nur nach oben) im
      Verbrauchergeschäft unwirksam. -/
  | einseitigeWertsicherungUnwirksam
  /-- § 6 Abs 3 KSchG: Unklare oder unverständliche Formblattklausel im Verbrauchergeschäft unwirksam. -/
  | klauselIntransparent
  deriving DecidableEq, Repr

/-- Mindestbefristungsdauer in Monaten nach § 29 Abs 1 Z 3 lit b MRG (Fassung seit 1. Jänner 2026):
    60 Monate (5 Jahre) bei Unternehmer-Vermieter, 36 Monate (3 Jahre) bei privatem Vermieter.
    **Ohne Stichtag:** Die Funktion gilt nur für Verträge, die nach dem 31. Dezember 2025 geschlossen oder
    erneuert werden (§ 49k Abs 4 MRG); die Wahl nach dem Tag trifft `mindestbefristungAm`. -/
def mindestbefristungMonate (vermieterUnternehmer : Bool) : Nat :=
  if vermieterUnternehmer then 60 else 36

/-- § 29 Abs 1 Z 3 lit b MRG mit § 49k Abs 4: Mindestdauer für eine am `abschluss` geschlossene oder
    zuletzt erneuerte Befristung; davor immer drei Jahre. -/
def mindestbefristungAm (abschluss : Grundlagen.Datum) (vermieterUnternehmer : Bool) : Nat :=
  if Uebergang5Milg.neueFassung29 abschluss none then mindestbefristungMonate vermieterUnternehmer else 36

/-- Ist ein Verbrauchergeschäft im Sinn des KSchG gegeben? -/
def Wohnungsmietvertrag.verbrauchergeschaeft (v : Wohnungsmietvertrag) : Bool :=
  v.vermieterUnternehmer && v.mieterVerbraucher

/-- Hilfsfunktion: hängt `m` an, wenn `b` gilt. -/
def wenn (b : Bool) (m : Mangel) : List Mangel :=
  if b then [m] else []

/-- Stufe 1: Vollständigkeitsprüfung der wesentlichen Vertragsbestandteile. -/
def vollstaendigkeitsMaengel (v : Wohnungsmietvertrag) : List Mangel :=
  wenn v.mietobjekt.isNone .fehltMietobjekt ++
  wenn v.mietzinsCent.isNone .fehltMietzins ++
  wenn v.dauer.isNone .fehltDauer

/-- Stufe 2: Klausel- und Rechtskonformitätsprüfung gegen MRG, ABGB, KSchG und OGH. -/
def klauselMaengel (v : Wohnungsmietvertrag) : List Mangel :=
  let mrg := v.bereich.hatMrgSchutz
  let voll := decide (v.bereich = .voll)
  let kons := v.verbrauchergeschaeft
  -- Befristung (§ 29 MRG, OGH RS0112243)
  (match v.dauer with
   | some (.befristet monate schriftlich verzicht frist) =>
       wenn (mrg && !schriftlich) .befristungNichtSchriftlich ++
       wenn (mrg && monate < mindestbefristungAm v.abschluss v.vermieterUnternehmer) .befristungZuKurz ++
       wenn (mrg && (12 < verzicht || 3 < frist)) .mieterKuendigungsrechtEingeschraenkt
   | _ => []) ++
  -- Kündigungsschutz (§ 30 Abs 3 MRG)
  wenn (mrg && v.vermieterKuendigungUnbeschraenkt) .vermieterKuendigungUnzulaessig ++
  -- Kaution (§ 16b MRG, OGH RS0133070)
  (match v.kaution with
   | some k => wenn (mrg && 0 < k.monatsmieten && !k.fruchtbringendMitZinsen) .kautionNichtFruchtbringend
   | none => []) ++
  -- Therme: im Vollanwendungsbereich § 3 Abs 2 Z 2a MRG (OGH RS0134671), im Teilanwendungsbereich
  -- Art 4 § 1 WRN 2015 (OGH 9Ob4/23p, RS0134743): Überwälzung nichtig
  wenn (mrg && v.thermeErhaltungAufMieter) .thermeUeberwaelzungUnzulaessig ++
  -- Vollanwendungsbereich-spezifische Verbote (§ 21 MRG, OGH RS0112440)
  wenn (voll && v.fremdeBetriebskostenUeberwaelzt) .betriebskostenAusserhalbKatalog ++
  wenn (voll && v.vertragserrichtungskostenAufMieter) .vertragserrichtungskostenUnzulaessig ++
  -- Allgemein zwingendes ABGB (§ 1096 Abs 1 Satz 3, § 879 Abs 3 + OGH RS0020760)
  wenn v.verzichtAufZinsminderung .zinsminderungsverzichtUnwirksam ++
  wenn (v.formblatt && v.pauschaleAusmalpflicht) .pauschaleAusmalpflichtNichtig ++
  -- KSchG im Verbrauchergeschäft (§ 6 Abs 1 Z 5 + OGH RS0115215, § 6 Abs 3)
  wenn (kons && decide (v.wertsicherung = .nurNachOben)) .einseitigeWertsicherungUnwirksam ++
  wenn (kons && v.formblatt && v.intransparenteKlausel) .klauselIntransparent

/-- Gesamtprüfung eines Wohnungsmietvertrags. -/
def pruefe (v : Wohnungsmietvertrag) : List Mangel :=
  vollstaendigkeitsMaengel v ++ klauselMaengel v

/-- Ist der Mietvertrag im Modell vollständig und frei von unzulässigen Klauseln? -/
def zulaessig (v : Wohnungsmietvertrag) : Bool :=
  (pruefe v).isEmpty

/-- § 29 Abs 3 lit a MRG: Gilt der Vertrag im Ergebnis als befristet oder (bei unzulässiger
    Befristung) kraft Gesetzes als unbefristet? -/
def giltAlsUnbefristet (v : Wohnungsmietvertrag) : Bool :=
  match v.dauer with
  | none => false
  | some .unbefristet => true
  | some (.befristet monate schriftlich _ _) =>
      v.bereich.hatMrgSchutz && (!schriftlich || monate < mindestbefristungAm v.abschluss v.vermieterUnternehmer)

/-! ## Allgemeine Sätze -/

private theorem not_zulaessig_of_mem {v : Wohnungsmietvertrag} {m : Mangel} (h : m ∈ pruefe v) :
    zulaessig v = false := by
  unfold zulaessig
  cases hp : pruefe v with
  | nil => rw [hp] at h; contradiction
  | cons _ _ => rfl

/-- Rechtslage seit 1. Jänner 2026 (§ 29 Abs 1 Z 3 lit b MRG): Eine 4-Jahres-Befristung (48 Monate)
    ist bei einem privaten Vermieter zulässig (≥ 36), bei einem Unternehmer-Vermieter aber zu kurz
    (< 60) und gilt dort nach § 29 Abs 3 lit a als unbefristet. -/
theorem unternehmer_fuenf_jahre_privat_drei_jahre :
    mindestbefristungMonate false = 36 ∧
    mindestbefristungMonate true = 60 ∧
    48 < mindestbefristungMonate true ∧
    mindestbefristungMonate false ≤ 48 := by
  decide

/-- **Befund (§ 49k Abs 4):** Beim Unternehmer-Vermieter genügen für einen bis 31. Dezember 2025 geschlossenen
    Vertrag 36 Monate; ab 1. Jänner 2026 sind es 60. -/
theorem befristung_vor_2026_genuegen_drei_jahre :
    mindestbefristungAm ⟨2025, 12, 31⟩ true = 36 ∧ mindestbefristungAm ⟨2026, 1, 1⟩ true = 60 ∧
    mindestbefristungAm ⟨2026, 1, 1⟩ false = 36 := by decide

/-- § 1096 Abs 1 Satz 3 ABGB: Ein Vorausverzicht auf die Zinsminderung ist in *jedem*
    Anwendungsbereich (Voll, Teil und ABGB-Vollausnahme) zwingend unwirksam. -/
theorem zinsminderungsverzicht_immer_unwirksam (v : Wohnungsmietvertrag)
    (h : v.verzichtAufZinsminderung = true) :
    Mangel.zinsminderungsverzichtUnwirksam ∈ pruefe v ∧ zulaessig v = false := by
  have hm : Mangel.zinsminderungsverzichtUnwirksam ∈ pruefe v := by
    simp [pruefe, klauselMaengel, wenn, h]
  exact ⟨hm, not_zulaessig_of_mem hm⟩

/-- § 29 Abs 3 lit a MRG: Eine im MRG-Bereich zu kurze Befristung führt dazu, dass der Vertrag kraft
    Gesetzes als unbefristet gilt. -/
theorem zu_kurze_befristung_wird_unbefristet (v : Wohnungsmietvertrag)
    (monate verzicht frist : Nat) (schriftlich : Bool)
    (hmrg : v.bereich.hatMrgSchutz = true)
    (hd : v.dauer = some (.befristet monate schriftlich verzicht frist))
    (hk : monate < mindestbefristungAm v.abschluss v.vermieterUnternehmer) :
    giltAlsUnbefristet v = true ∧ Mangel.befristungZuKurz ∈ pruefe v := by
  constructor
  · simp [giltAlsUnbefristet, hd, hmrg, hk]
  · simp [pruefe, klauselMaengel, hd, hmrg, hk, wenn]

/-! ## Rechtsprechung -/

/-- OGH RS0020760 (`ECLI:AT:OGH0002:1970:RS0020760`) mit § 879 Abs 3 ABGB: Eine pauschale
    Ausmalpflicht in einem Vertragsformblatt ist in jedem Anwendungsbereich nichtig. -/
theorem pauschale_ausmalpflicht_im_formblatt_nichtig (v : Wohnungsmietvertrag)
    (hf : v.formblatt = true) (ha : v.pauschaleAusmalpflicht = true) :
    Mangel.pauschaleAusmalpflichtNichtig ∈ pruefe v ∧ zulaessig v = false := by
  have hm : Mangel.pauschaleAusmalpflichtNichtig ∈ pruefe v := by
    simp [pruefe, klauselMaengel, wenn, hf, ha]
  exact ⟨hm, not_zulaessig_of_mem hm⟩

/-- OGH RS0115215 (`ECLI:AT:OGH0002:2001:RS0115215`) mit § 6 Abs 1 Z 5 KSchG: Eine einseitige
    Wertsicherungsklausel (nur nach oben) ist im Verbrauchergeschäft immer unwirksam. -/
theorem einseitige_wertsicherung_im_verbrauchergeschaeft_unwirksam (v : Wohnungsmietvertrag)
    (hu : v.vermieterUnternehmer = true) (hv : v.mieterVerbraucher = true)
    (hw : v.wertsicherung = .nurNachOben) :
    Mangel.einseitigeWertsicherungUnwirksam ∈ pruefe v ∧ zulaessig v = false := by
  have hm : Mangel.einseitigeWertsicherungUnwirksam ∈ pruefe v := by
    simp [pruefe, klauselMaengel, Wohnungsmietvertrag.verbrauchergeschaeft, wenn, hu, hv, hw]
  exact ⟨hm, not_zulaessig_of_mem hm⟩

/-- OGH RS0134671 (`ECLI:AT:OGH0002:2024:RS0134671`) mit § 3 Abs 2 Z 2a MRG: Im
    Vollanwendungsbereich (und, seit der WRN 2015, auch im Teilanwendungsbereich, OGH 9Ob4/23p) darf die
    Erhaltung einer mitvermieteten Heiztherme nicht auf den Mieter
    überwälzt werden. -/
theorem therme_ueberwaelzung_im_vollanwendungsbereich_unwirksam (v : Wohnungsmietvertrag)
    (hb : v.bereich = .voll) (ht : v.thermeErhaltungAufMieter = true) :
    Mangel.thermeUeberwaelzungUnzulaessig ∈ pruefe v ∧ zulaessig v = false := by
  have hm : Mangel.thermeUeberwaelzungUnzulaessig ∈ pruefe v := by
    simp [pruefe, klauselMaengel, wenn, hb, ht, Anwendungsbereich.hatMrgSchutz]
  exact ⟨hm, not_zulaessig_of_mem hm⟩

/-- OGH 9Ob4/23p (RS0134743) mit Art 4 § 1 WRN 2015: Auch im Teilanwendungsbereich ist die Überwälzung
    der Therme auf den Mieter nichtig. -/
theorem therme_ueberwaelzung_im_teilanwendungsbereich_unwirksam (v : Wohnungsmietvertrag)
    (hb : v.bereich = .teil) (ht : v.thermeErhaltungAufMieter = true) :
    Mangel.thermeUeberwaelzungUnzulaessig ∈ pruefe v ∧ zulaessig v = false := by
  have hm : Mangel.thermeUeberwaelzungUnzulaessig ∈ pruefe v := by
    simp [pruefe, klauselMaengel, wenn, hb, ht, Anwendungsbereich.hatMrgSchutz]
  exact ⟨hm, not_zulaessig_of_mem hm⟩

/-- OGH RS0112440 (`ECLI:AT:OGH0002:1999:RS0112440`): Im MRG-Vollanwendungsbereich ist die Überwälzung
    von Vertragserrichtungskosten auf den Mieter unzulässig. -/
theorem vertragserrichtungskosten_im_vollanwendungsbereich_unwirksam (v : Wohnungsmietvertrag)
    (hb : v.bereich = .voll) (hk : v.vertragserrichtungskostenAufMieter = true) :
    Mangel.vertragserrichtungskostenUnzulaessig ∈ pruefe v ∧ zulaessig v = false := by
  have hm : Mangel.vertragserrichtungskostenUnzulaessig ∈ pruefe v := by
    simp [pruefe, klauselMaengel, wenn, hb, hk]
  exact ⟨hm, not_zulaessig_of_mem hm⟩

/-! ## Vorzeitige Kündigung durch den Mieter und Ablauf (§ 29 Abs 2 und 3 MRG) -/

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- § 29 Abs 2 MRG (wirksam befristete Wohnungsmiete): Die Kündigung wirkt zum ersten Monatsletzten, für den
    die dreimonatige Frist ab dem Zugang noch offen war und der nicht vor dem sechzehnten Monat liegt (ein
    Jahr Bestand, dann drei Monate Frist; vor Ablauf des Jahres zugegangene Kündigungen wirken zu diesem
    frühesten Termin, OGH RS0134093, § 33 Abs 1 analog). `beginn` ist der Beginn der ursprünglich
    vereinbarten Vertragsdauer.

    * @key p29/abs2 -/
def endeKuendigungBefristet29 (beginn zugang : Datum) : Datum :=
  let a := zugang.plusMonate 3
  let b := beginn.plusMonate 15
  AustrianLawLean.Grundlagen.Kuendigungstermin.monatsende (if Datum.le a b then b else a)

/-- Folge des Ablaufs eines wirksam befristeten Wohnungsmietvertrags, wenn der Mieter weiter wohnt. -/
inductive NachAblauf where
  /-- Aufgelöst: Der Vermieter hat die Fortsetzung rechtzeitig abgelehnt oder Klage erhoben. -/
  | beendet
  /-- Einmalig erneuert (fünf oder drei Jahre); der Mieter kann jederzeit mit drei Monaten Frist kündigen. -/
  | erneuert
  /-- Unbefristet. -/
  | unbefristet
  /-- Von den Umständen abhängig. -/
  | offen
  deriving DecidableEq, Repr

/-- § 29 Abs 3 lit b MRG: Wird der Vertrag nach Ablauf weder verlängert noch aufgelöst, gilt er einmalig als
    erneuert; läuft auch diese Zeit ab, ohne dass er aufgelöst wird, als unbefristet. `aufgeloest` ist die
    Wertung, ob rechtzeitig abgelehnt oder geklagt wurde (§ 569 ZPO, OGH RS0032952).

    * @key p29/abs3/litb/satz1
    * @key p29/abs3/litb/satz2 -/
def nachAblauf29 (aufgeloest : Wertung) (schonEinmalErneuert : Bool) : NachAblauf :=
  match aufgeloest with
  | .ja => .beendet
  | .offen => .offen
  | .nein => if schonEinmalErneuert then .unbefristet else .erneuert

/-- Grenzfälle zu § 29 Abs 2: Beginn 1. Dezember 2018 (Fall 8 Ob 79/22h): Kündigung vom 23. März 2019
    wirkt erst zum 31. März 2020; ebenso bei Zugang am 30. November 2019, ein Tag später zum selben Termin,
    im Jänner 2020 zum 30. April 2020. -/
theorem kuendigungBefristet29_grenzen :
    endeKuendigungBefristet29 ⟨2018, 12, 1⟩ ⟨2019, 3, 23⟩ = ⟨2020, 3, 31⟩ ∧
    endeKuendigungBefristet29 ⟨2018, 12, 1⟩ ⟨2019, 11, 30⟩ = ⟨2020, 3, 31⟩ ∧
    endeKuendigungBefristet29 ⟨2018, 12, 1⟩ ⟨2019, 12, 1⟩ = ⟨2020, 3, 31⟩ ∧
    endeKuendigungBefristet29 ⟨2018, 12, 1⟩ ⟨2020, 1, 2⟩ = ⟨2020, 4, 30⟩ := by decide

/-- § 29 Abs 3 lit b: Die Erneuerung erfolgt genau einmal; danach ist der Vertrag unbefristet. -/
theorem nachAblauf29_einmalig :
    nachAblauf29 .nein false = .erneuert ∧ nachAblauf29 .nein true = .unbefristet ∧
    nachAblauf29 .ja false = .beendet ∧ nachAblauf29 .ja true = .beendet := by decide

end AustrianLawLean.MRG.Mietvertrag
