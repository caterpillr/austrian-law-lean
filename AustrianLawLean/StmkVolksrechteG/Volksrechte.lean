import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Volksrechtegesetz: Volksbegehren, Eintragungsfrist, Volksabstimmung auf Antrag und Ergebnis

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Volksrechtegesetz (Gesetzesnummer 20000542), Gesamtfassung in Kraft am 29. Dezember 2026, abgerufen am
28. Dezember 2026, CC BY 4.0. Fassung je Bestimmung: § 14 `LST40008983`, § 16 `LST40008985`, § 18 `LST40008987`, § 20 `LST40008989`,
§ 22 `LST40008991`, § 40 `LST40009009`, § 42 `LST40009011`, § 52 `LST40017350`, § 55 `LST40009024`, § 58 `LST40009027`, § 59 `LST40017351`,
§ 61 `LST40009029`, § 63 `LST40009031`, § 66 `LST40009034`, § 70 `LST40009038`.

Wortlaut (Auszug):

* § 14 Abs 3: „Ein Volksbegehren liegt vor, wenn es von mindestens 17.000 der für die Wahl zum Landtag Stimmberechtigten gestellt wird.“
* § 18 Abs 1: „Die Landesregierung hat mit Bescheid innerhalb von vier Wochen zu entscheiden, ob der Antrag den Voraussetzungen der §§ 14 Abs. 1
  und 2, 15 Abs. 1 und 2, 16 und 17 entspricht.“
* § 20: „Als Eintragungsfrist ist eine Frist von acht Tagen festzusetzen, die mit einem Samstag beginnen muß. Sie darf frühestens vier Wochen nach
  der Kundmachung der Verordnung gemäß § 19 beginnen und muß spätestens vier Monate nach diesem Zeitpunkt enden.“
* § 40: „Ist ein Volksbegehren von mindestens 50.000 der für die Wahl zum Landtag Stimmberechtigten gestellt worden und faßt der Landtag innerhalb
  eines Jahres keinen dem Volksbegehren entsprechenden Gesetzesbeschluß, so ist das Volksbegehren einer Volksabstimmung zu unterziehen, wenn es der
  Zustellungsbevollmächtigte des Volksbegehrens innerhalb von drei Wochen nach Ablauf der Jahresfrist oder nach der Beschlußfassung verlangt.“
* § 52 Abs 1: „In der Volksabstimmung entscheidet die unbedingte Mehrheit der abgegebenen gültigen Stimmen.“
* § 52 Abs 2: „… binnen sechs Wochen nach Fassung des Gesetzesbeschlusses verlangt wird a) von mindestens 50.000 der für die Wahl zum Landtag
  Stimmberechtigten oder b) von mindestens 50 Gemeinden des Landes Steiermark auf Grund gleich lautender Gemeinderatsbeschlüsse.“
* § 55 Abs 1: „Der Antrag auf Durchführung einer Volksabstimmung muss von mindestens 50.000 der für die Wahl zum Landtag Stimmberechtigten
  unterzeichnet sein.“
* § 63 Abs 1: „Der Tag der Volksabstimmung muß ein Sonntag oder ein gesetzlicher Feiertag innerhalb von drei Monaten nach Kundmachung der
  Verordnung (§ 61) sein.“
* § 63 Abs 2: „Als Tag der Volksabstimmung darf kein Tag festgesetzt werden, an dem eine Wahl zu einem allgemeinen Vertretungskörper oder die Wahl
  des Bundespräsidenten stattfindet.“
* § 70 Abs 1: „Der Stimmzettel ist gültig, wenn ein amtlicher Stimmzettel verwendet wurde, und aus diesem eindeutig hervorgeht, ob der Abstimmende
  mit ja oder nein gestimmt hat.“

## Geltungsbeginn

Modelliert ist die Fassung vom 29. Dezember 2026. Seit 1. Jänner 1987 (RIS „ab“) gelten § 14, § 18, § 20, § 42, § 58, § 63 und § 70, seit
14. Oktober 2005 § 16, § 22, § 40, § 55, § 61 und § 66, seit 1. Jänner 2015 § 52 und § 59 in dieser Form. Frühere Fassungen sind nicht verglichen.
Nur die mit `…Ab` gekennzeichneten Funktionen geben vor dem Datum `none`; die übrigen rechnen nach der heutigen Fassung, auch für ältere Verfahren (Lücke, nicht geprüft).

## Lesarten

* **Entscheidung innerhalb von vier Wochen (§ 18 Abs 1, § 42, § 58):** Der Tag des Eingangs zählt nicht mit (Lesart). Die Verschiebung eines
  Fristendes auf einen freien Tag ist offen (`rechtzeitigMitOderOhneVerschiebung`).
* **Sechs Wochen nach Fassung (§ 52 Abs 2):** Der Tag der Fassung zählt nicht mit, das Ende ist der 42. Tag danach (Lesart). Hier wird ein
  Höchstfrist-Satz ebenfalls nur mit offener Verschiebung geprüft.
* **„Frühestens vier Wochen“ (§ 20):** Lesart: der 28. Tag nach der Kundmachung ist der früheste Tag des Beginns; der Beginn am 28. Tag selbst ist erlaubt.
* **Ende der Eintragungsfrist (§ 20):** Acht Tage ab dem Samstag: der Beginn zählt mit, der achte Tag ist ein Samstag (Beginn + 7 Tage). Das Ende
  muss bis zum Ablauf von vier Monaten nach dem frühesten Beginn liegen (Monatsrechnung nach `Datum.plusMonate`). „Diesem Zeitpunkt“ kann die Kundmachung oder der früheste Beginn sein: beide Lesarten werden gerechnet; gehen sie verschieden aus, ist das Ergebnis `offen`.
* **‚Drei Monate nach Kundmachung‘ (§ 63 Abs 1):** Monatsrechnung; der Tag des Ablaufs ist noch zulässig (Lesart: „innerhalb“).
* **„Unbedingte Mehrheit der abgegebenen gültigen Stimmen“ (§ 52 Abs 1):** Mehr „ja“ als „nein“ unter den gültigen Stimmen. Bei
  Gleichstand wird das Gesetz nicht angenommen (Lesart aus „unbedingte Mehrheit“, kein Rechtssatz dazu). Die Stimmberechtigten, nicht die
  abgegebenen Stimmen, sind nicht Maßstab (anders als § 22 des Burgenländischen Volksabstimmungsgesetzes, siehe dort).
* **Wahltag (§ 63 Abs 2):** Ob an dem Tag eine Wahl stattfindet, ist eine Tatsache und Eingabe.
* **Feiertag (§ 63 Abs 1):** Für einen Tag, der nicht Sonntag ist, entscheidet der gesetzliche Feiertag; das Modell übergibt ihn als Eingabe
  (ohne Voreinstellung; die Aufrufer geben `offen` ein).

## Rechtsprechung

Abgefragt am 28. Dezember 2026: Suchworte ‚Volksbegehren Eintragungsfrist Steiermark‘ bei Vwgh (Rechtssätze): null Treffer;
‚Volksabstimmung Steiermark Landesregierung Verordnung‘ bei Vfgh (Rechtssätze): null Treffer. Aus der Fundstellenliste desselben
Rechtsbereichs stammen die Entscheidungen zu § 156 Abs 2 (Volksbefragung, Antrag mit zwei Fragen: VwGH Ra 2023/01/0248, ECLI:AT:VWGH:2023:RA2023010248.L01;
VwGH Ra 2017/01/0118; VwGH 2013/01/0126; LVwG 41.16-113/2023, ECLI:AT:LVWGST:2023:LVwG.41.16.113.2023, und weitere). Sie betreffen die
Abschnitte XI der Gemeindeebene und sind nicht Gegenstand dieses Moduls.
Für die modellierten Bestimmungen liegt damit keine Rechtsprechung vor, die eine Lesart entscheidet. Die Abfrage bei Justiz entfällt.

## Befunde

* **Eintragungsbeginn (`eintragungsbeginnZulaessig`):** Der Samstag muss mindestens 28 Tage nach der Kundmachung liegen, und sein Ende bleibt
  innerhalb der Vier-Monats-Grenze. Grenzen beidseitig (`eintragung_ende_grenze`): der 24. April 2027 ist zulässig, der 1. Mai 2027 offen (Lesart „diesem Zeitpunkt“), der 29. Mai 2027 nicht.
* **Abstimmungstag (`abstimmungstagStmk`):** Drei Monate nach der Kundmachung ist der Sonntag 4. April 2027 noch zulässig, der 11. April 2027
  nicht (`abstimmungstag_frist_grenze`). Am Feiertag ist es eine Eingabe.
* **Gleichstand (`gleichstand_nein`):** Bei gleich vielen gültigen „ja“ und „nein“ ist das Gesetz nach § 52 Abs 1 nicht angenommen, nach der Lesart.
* **Schwellen:** 17.000 für ein Volksbegehren (§ 14 Abs 3), 50.000 für Antrag und Abstimmung (§ 40, § 52 Abs 2, § 55), 50 Gemeinden (§ 52 Abs 2 lit b, § 59).
  Für 17.000 und 50.000 sind die Grenzen beidseitig gesichert (`volksbegehren_grenze`, `antrag_grenze`); die 50 Gemeinden sind nur über `gemeindenAntragGenugAb` geprüft.

## Nicht modelliert

* § 15 Abs 3 (Initiativrecht, 85.000 Unterstützer), § 14 Abs 1 und 2 (Ausschlüsse, Form), § 16 Abs 1 (1.700 Unterschriften und Nachreichfrist des § 18 Abs 3), § 16 Abs 2, §§ 46 bis 51 (Initiative, Gemeindeinitiative: gleiche Mechanik, nicht gesondert modelliert).
* § 16 Abs 1 bis 6 (Form des Einleitungsantrags, Stimmrechtsbestätigung), § 17 (Antragslisten), § 19 (Verordnung), § 21 bis § 39 (Eintragungsverfahren,
  Zulassung, Einspruch, Ermittlung, Vorlage an den Landtag): Verfahrensregeln ohne eigene Rechtsfolge im Modell, mit Ausnahme der Frist und der Schwelle.
* § 22 (Stimmrecht zur Eintragung, Stichtag am letzten Tag der Eintragungsfrist): Eingabe, nicht modelliert.
* §§ 41, 43 bis 45 (Antrag, Verordnung und Verfahren nach dem Volksbegehren; § 40 ist modelliert), §§ 53, 54, 56, 57 (Information, Antrag, Mehrfachanträge), § 61 bis § 62 (Verordnung, Auflage),
  § 64 (Bundesregierung: Einspruch oder Zustimmung, Anordnung zurückgestellt), §§ 65 bis 77 ohne § 67 Abs 2 (`auflageRechtzeitig`) und § 70 (`gueltig`): Abstimmungsverfahren, Ermittlung, Feststellung. Ausnahme nach Art 72 Abs 2 und 3 L-VG (§ 52 Abs 2) ist keine Eingabe; nichtamtliche Zettel nicht modelliert.
* §§ 82 bis 195 (Volksbefragung, Gemeindeebene, Kosten, Strafen): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 16, 18, 20, 40, 52, 55, 59, 63, 70 Stmk VolksrechteG, keine eigenen Rechtssätze | `eintragung_ende_grenze`, `abstimmungstag_frist_grenze`, `gleichstand_nein`

namespace AustrianLawLean.StmkVolksrechteG

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 14 Abs 3: ein Volksbegehren liegt vor bei mindestens 17.000 Stimmberechtigten (Unterstützer sind Eingabe). -/
def volksbegehrenSchwelle : Nat := 17000

/-- § 40 Abs 1 und § 52 Abs 2 lit a sowie § 55 Abs 1: mindestens 50.000 Stimmberechtigte. -/
def antragSchwelle : Nat := 50000

/-- § 52 Abs 2 lit b und § 59 Abs 1: mindestens 50 Gemeinden. -/
def gemeindenSchwelle : Nat := 50

/-- § 14 Abs 3: ein Volksbegehren liegt vor (Unterstützer als Eingabe). -/
def volksbegehrenVorliegt (unterstuetzer : Nat) : Bool := decide (volksbegehrenSchwelle ≤ unterstuetzer)

/-- § 55 Abs 1: der Antrag auf Volksabstimmung ist von mindestens 50.000 Stimmberechtigten unterzeichnet (Lesart: die Unterschriften sind gültig). -/
def antragAufAbstimmungGenug (unterschriften : Nat) : Bool := decide (antragSchwelle ≤ unterschriften)

/-- § 18 Abs 1 und § 58 Abs 1: Entscheidung über den Antrag innerhalb von vier Wochen; Lesart: der Tag des Eingangs zählt nicht mit. -/
def entscheidungRechtzeitig (eingang entscheid : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (AustrianLawLean.Grundlagen.Datum.plusTage eingang 28) entscheid

/-- § 52 Abs 2: Das Verlangen auf Volksabstimmung ist binnen sechs Wochen nach der Fassung des Gesetzesbeschlusses zu stellen
    (42 Tage danach, Lesart; Verschiebung offen). -/
def verlangenRechtzeitig (fassung einreichung : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (AustrianLawLean.Grundlagen.Datum.plusTage fassung 42) einreichung

/-- § 20: Die Eintragungsfrist beginnt an einem Samstag (Wochentag 5), frühestens 28 Tage nach der Kundmachung der Verordnung (§ 19)
    und endet am achten Tag (Beginn + 7 Tage, ein Samstag). Das Ende muss spätestens vier Monate nach dem frühesten Beginn liegen (Monatsrechnung).
    Die Bedingungen sind notwendig: sind sie alle erfüllt, ist der Beginn zulässig (`ja`); sonst `nein`. -/
def eintragungsbeginnZulaessig (kundmachung beginn : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  let frueh := AustrianLawLean.Grundlagen.Datum.plusTage kundmachung 28
  let spaetA := AustrianLawLean.Grundlagen.Datum.plusMonate frueh 4
  let spaetB := AustrianLawLean.Grundlagen.Datum.plusMonate kundmachung 4
  let ende := AustrianLawLean.Grundlagen.Datum.plusTage beginn 7
  if !(decide (beginn.wochentag = 5) && AustrianLawLean.Grundlagen.Datum.le frueh beginn) then .nein
  else if AustrianLawLean.Grundlagen.Datum.le ende spaetB then .ja
  else if AustrianLawLean.Grundlagen.Datum.le ende spaetA then .offen
  else .nein

/-- § 40 Abs 1: Volksabstimmung auf Antrag des Zustellungsbevollmächtigten, wenn der Landtag innerhalb eines Jahres nicht entsprechend beschließt.
    Der Antrag muss binnen drei Wochen nach Ablauf der Jahresfrist oder nach der Beschlussfassung gestellt werden (Lesart: das Ereignis ist eine Eingabe; der Text nennt Jahresfrist und Beschluss ohne Vorrang;
    ist das Ereignis `ereignis`, drei Wochen = 21 Tage danach). -/
def antragNachJahresfristRechtzeitig (ereignis einreichung : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (AustrianLawLean.Grundlagen.Datum.plusTage ereignis 21) einreichung

/-- § 52 Abs 1: „unbedingte Mehrheit der abgegebenen gültigen Stimmen“ (Lesart: mehr „ja“ als „nein“). -/
def unbedingteMehrheit (ja nein : Nat) : Bool := decide (nein < ja)

/-- § 63 Abs 1 und Abs 2: Der Abstimmungstag ist ein Sonntag (Wochentag 6) oder ein gesetzlicher Feiertag (Eingabe `feiertag`), innerhalb von drei
    Monaten nach der Kundmachung der Verordnung, und kein Wahltag (Eingabe `wahltag`; dazu die Bundespräsidentenwahl, § 63 Abs 2). -/
def abstimmungstagStmk (kundmachung tag : AustrianLawLean.Grundlagen.Datum) (feiertag wahltag : Wertung) : Wertung :=
  let innerhalb := AustrianLawLean.Grundlagen.Datum.le kundmachung tag &&
    AustrianLawLean.Grundlagen.Datum.le tag (AustrianLawLean.Grundlagen.Datum.plusMonate kundmachung 3)
  Wertung.und (Wertung.ofBool innerhalb)
    (Wertung.und (if tag.wochentag = 6 then .ja else feiertag) (Wertung.nicht wahltag))

/-- § 67 Abs 2: die Stimmlisten liegen spätestens am 21. Tag nach der Kundmachung der Verordnung auf (Höchstfrist, Verschiebung offen). -/
def auflageRechtzeitig (kundmachung auflage : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (AustrianLawLean.Grundlagen.Datum.plusTage kundmachung 21) auflage

/-- § 70 Abs 1: die Kategorien eines Stimmzettels (`unklar` fasst die Fälle zusammen, in denen nicht eindeutig erkennbar ist, ob „ja“ oder
    „nein“ gestimmt wurde). -/
inductive Stimmzettel where
  | ja
  | nein
  | beides
  | unbekennzeichnet
  | unklar
  deriving DecidableEq, Repr

/-- § 70 Abs 1: gültig ist der Zettel nur, wenn er eindeutig mit „ja“ oder „nein“ beantwortet ist. -/
def gueltig : Stimmzettel → Bool
  | .ja => true
  | .nein => true
  | _ => false

/-! ## Fassungsgrenzen: Stichtag des Verfahrens -/

/-- Die modellierte Fassung gilt für Verfahren ab dem Datum `fassung`. Vor diesem Datum gibt es keine Antwort (`none`). -/
def mitFassung {α : Type} (fassung stichtag : AustrianLawLean.Grundlagen.Datum) (x : α) : Option α :=
  if AustrianLawLean.Grundlagen.Datum.le fassung stichtag then some x else none

/-- § 55 Abs 1 (Fassung seit 14. Oktober 2005). -/
def antragAufAbstimmungGenugAb (stichtag : AustrianLawLean.Grundlagen.Datum) (unterschriften : Nat) : Option Bool :=
  mitFassung ⟨2005, 10, 14⟩ stichtag (antragAufAbstimmungGenug unterschriften)

/-- § 40 Abs 1 (Fassung seit 14. Oktober 2005): Antrag nach Jahresfrist. -/
def antragNachJahresfristAb (stichtag ereignis einreichung : AustrianLawLean.Grundlagen.Datum) : Option Wertung :=
  mitFassung ⟨2005, 10, 14⟩ stichtag (antragNachJahresfristRechtzeitig ereignis einreichung)

/-- § 52 Abs 1 (Fassung seit 1. Jänner 2015): unbedingte Mehrheit. -/
def unbedingteMehrheitAb (stichtag : AustrianLawLean.Grundlagen.Datum) (ja nein : Nat) : Option Bool :=
  mitFassung ⟨2015, 1, 1⟩ stichtag (unbedingteMehrheit ja nein)

/-- § 52 Abs 2 (Fassung seit 1. Jänner 2015): sechs Wochen nach der Fassung. -/
def verlangenRechtzeitigAb (stichtag fassung einreichung : AustrianLawLean.Grundlagen.Datum) : Option Wertung :=
  mitFassung ⟨2015, 1, 1⟩ stichtag (verlangenRechtzeitig fassung einreichung)

/-- § 59 Abs 1 (Fassung seit 1. Jänner 2015): 50 Gemeinden. -/
def gemeindenAntragGenugAb (stichtag : AustrianLawLean.Grundlagen.Datum) (gemeinden : Nat) : Option Bool :=
  mitFassung ⟨2015, 1, 1⟩ stichtag (decide (gemeindenSchwelle ≤ gemeinden))

/-- Beispiele der Fassungsgrenze: ein Verfahren im Jahr 2014 hat für § 52 keine Antwort, ab dem 1. Jänner 2015 schon. -/
theorem fassung_grenze :
    unbedingteMehrheitAb ⟨2014, 12, 31⟩ 51 50 = none ∧ unbedingteMehrheitAb ⟨2015, 1, 1⟩ 51 50 = some true := by
  decide +kernel

/-! ## Beispiele und Sätze -/

/-- Grenze der Volksbegehren-Schwelle: 17.000 reichen, 16.999 nicht. -/
theorem volksbegehren_grenze : volksbegehrenVorliegt 17000 = true ∧ volksbegehrenVorliegt 16999 = false := by decide

/-- Grenze der Antrags-Schwelle: 50.000 reichen, 49.999 nicht. -/
theorem antrag_grenze : antragAufAbstimmungGenug 50000 = true ∧ antragAufAbstimmungGenug 49999 = false := by decide

/-- § 52 Abs 1: Gleichstand (50 zu 50) nimmt das Gesetz nicht an. -/
theorem gleichstand_nein : unbedingteMehrheit 50 50 = false ∧ unbedingteMehrheit 51 50 = true := by decide

/-- § 20: Ein Beginn am Samstag 22. Mai 2027 ist mit der Kundmachung am 4. Jänner 2027 zulässig (Ende am 29. Mai 2027, vier Monate nach dem
    1. Februar 2027 ist der 1. Juni 2027). Am Samstag 29. Mai 2027 endet die Frist am 5. Juni, zu spät. -/
theorem eintragung_ende_grenze :
    eintragungsbeginnZulaessig ⟨2027, 1, 4⟩ ⟨2027, 4, 24⟩ = .ja ∧ eintragungsbeginnZulaessig ⟨2027, 1, 4⟩ ⟨2027, 5, 1⟩ = .offen ∧
      eintragungsbeginnZulaessig ⟨2027, 1, 4⟩ ⟨2027, 5, 29⟩ = .nein := by
  decide +kernel

/-- § 20: Zu früh ist der Samstag 30. Jänner 2027 (vor dem 1. Februar), der Samstag 6. Februar 2027 ist der erste zulässige. -/
theorem eintragung_frueh_grenze :
    eintragungsbeginnZulaessig ⟨2027, 1, 4⟩ ⟨2027, 1, 30⟩ = .nein ∧ eintragungsbeginnZulaessig ⟨2027, 1, 4⟩ ⟨2027, 2, 6⟩ = .ja := by
  decide +kernel

/-- § 63: Drei Monate nach der Kundmachung am 4. Jänner 2027 endet die Frist am 4. April 2027 (Sonntag, zulässig), am 11. April nicht mehr. -/
theorem abstimmungstag_frist_grenze :
    abstimmungstagStmk ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ .offen .nein = .ja ∧ abstimmungstagStmk ⟨2027, 1, 4⟩ ⟨2027, 4, 11⟩ .offen .nein = .nein := by
  decide +kernel

/-- § 63 Abs 2: an einem Wahltag ist die Abstimmung ausgeschlossen. -/
theorem wahltag_ausgeschlossen : abstimmungstagStmk ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ .offen .ja = .nein := by decide +kernel

/-- § 40 Abs 1: Antrag am 21. Tag nach dem Ereignis ist noch rechtzeitig, am 22. Tag nicht mehr (mit und ohne Verschiebung gleich, da kein
    freier Tag betroffen ist: Montag 1. Februar 2027 ist 21 Tage nach dem Montag 11. Jänner 2027). -/
theorem antrag_drei_wochen :
    antragNachJahresfristRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 2, 1⟩ = .ja ∧ antragNachJahresfristRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 2, 2⟩ = .nein := by
  decide +kernel

/-- § 70 Abs 1: eindeutig beantwortete Zettel sind gültig, der Zettel mit beiden Kreuzen nicht. -/
theorem gueltig_grenze : gueltig .ja = true ∧ gueltig .beides = false := by decide

/-- § 52 Abs 2 (42 Tage): Fassung am 4. Jänner 2027, Verlangen am Montag 15. Februar 2027 ja, am 16. Februar nein. -/
theorem verlangen_grenze :
    verlangenRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ = .ja ∧ verlangenRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ = .nein := by
  decide +kernel

/-- § 18 Abs 1 (28 Tage): Eingang am 4. Jänner 2027, Entscheidung am 1. Februar ja, am 2. Februar nein. -/
theorem entscheidung_grenze :
    entscheidungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧ entscheidungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein := by
  decide +kernel

/-- § 59 Abs 1: 50 Gemeinden reichen, 49 nicht (Fassung ab 1. Jänner 2015). -/
theorem gemeinden_grenze :
    gemeindenAntragGenugAb ⟨2015, 1, 1⟩ 50 = some true ∧ gemeindenAntragGenugAb ⟨2015, 1, 1⟩ 49 = some false := by
  decide +kernel

end AustrianLawLean.StmkVolksrechteG
