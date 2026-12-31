import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberg, Servituten-Ablösungsgesetz: Ablösung in Geld, Gegenleistung, Deckel und Fristen (§§ 2, 5, 8, 14, 15)

Servituten-Ablösungsgesetz (Vorarlberg), Wortlaut aus dem RIS, Fassung vom 30. Dezember 2026 (Gesetzesnummer 20000778),
CC BY 4.0.

§ 2 Satz 1: „Die Ablösung von Nutzungsrechten, die mit dem Besitze eines Gutes verbunden sind, ist nur zulässig, wenn dadurch
weder der gegenwärtige und zukünftige Wirtschaftsbetrieb dieses berechtigten Gutes, noch allgemeine Interessen der Landeskultur
gefährdet werden.“

§ 5 Einleitung: „Die Ablösung durch Zahlung eines Ablösungsbetrages darf nur dann und insoweit eintreten:“ danach die Ziffern
1 bis 4 (Grundstück dauernd außerstande zu decken; Gut als Betriebstätte aufgehört oder entzogen; Rechte dauernd entbehrlich
nach § 4; Rechte durch dauernden Ersatz entbehrlich).

§ 8 Abs 3 Satz 1: Die Geldentschädigung an den Verpflichteten soll „die Hälfte des Wertes der abgelösten Rechte nicht übersteigen“,
„es sei denn, dass der Berechtigte bzw. die Mehrheit der Berechtigten einer höheren Geldausgleichung zustimmen.“

§ 8 Abs 6: „In den Urkunden festgelegte Gegenleistungen sind in allen Fällen in Geld abzulösen, wobei der Jahreswert mit
4 Prozent zu kapitalisieren ist.“

§ 8 Abs 7 Satz 1: „Der Ausgleichsbetrag ist drei Monate nach Rechtskraft der Ablösungsurkunde fällig und allenfalls samt
gesetzlichen Zinsen vom Fälligkeitstage bei der Behörde binnen einer von dieser nach Maßgabe der Verhältnisse zu bestimmenden
Frist zu erlegen.“

§ 14 Abs 1: „Findet die Ablösung in Geld statt, so ist, falls kein Übereinkommen der Parteien über den Ablösungsbetrag zustande
kommt, derselbe von der Behörde auf Grund eines Sachverständigengutachten festzusetzen.“ Abs 2: „Ein Übereinkommen der
Beteiligten über den Ablösungsbetrag unterliegt der behördlichen Genehmigung, welche versagt werden kann, wenn nach dem
Ausspruch der Sachverständigen der Ablösungsbetrag derart niedrig wäre, dass dies einer Verschleuderung der Rechte
gleichkäme.“

§ 15 Abs 1: „Die Ablösungsbeträge sind binnen dreier Monate nach Rechtskraft der Ablösungsurkunde bei der Behörde zu erlegen.“

§ 15 Abs 2 Z 1 und Z 2: die Verwendungen der Ablösungskapitalien, je nach den Fällen des § 5 (Z 1 lit a bis e für § 5 Punkt 2
und 3; Z 2 lit a bis c für § 5 Punkt 1 und 4, „aber ausschließlich nur“).

Fassung: § 2 (`LVB40010114`); § 5 (`LVB40010117`); § 8 (`LVB40010136`); § 14 (`LVB40026878`); § 15 (`LVB40010139`); Gesetzesnummer `20000778`.

## Geltungsbeginn

`zulaessigAm` antwortet ab dem 1. Jänner 2014 (`none` davor); die übrigen Funktionen (`deckel`, `verwendung`,
`kapitalAusJahreswert`, `ablosungsbetrag`) haben kein Datum und gelten für die geltende Fassung. Die Fassungen von § 8 und § 15 gelten seit 1. Jänner 2014,
§ 2 und § 5 seit 1921 (`LVB40010114`, `LVB40010117`). Die Fristen des § 8 Abs 7 und des § 15 Abs 1 rechnet das Modell für eine
Rechtskraft ab dem 1. Jänner 2014. In den früheren Fassungen (1921 bis 2013) lauten § 8 Abs 3 und 6 gleich und
§ 15 Abs 1 bis auf die Bezeichnung der Behörde; modelliert sind sie nicht. § 14 steht in dieser Fassung seit 1. April 2017; frühere Fassungen sind nicht abgeglichen.

## Rechtsprechung

Suche im RIS am 30. Dezember 2026 (Justiz nach ‚Servituten-Ablösungsgesetz‘ und den Paragraphen 5, 8, 14, 15; VwGH, VfGH und LVwG
nach dem Gesetzesnamen). Die Suche ergab keinen Treffer bei VwGH, VfGH und LVwG (LVwG ab 2014).

* OGH 5 Ob 192/01y (12. März 2002), Entscheidungstext, Ersitzung einer Weidedienstbarkeit: das Gesetz wird nur erwähnt (§ 28 Abs 1,
  grundbücherliche Einverleibung von Amts wegen, in einer wiedergegebenen Argumentation). Kein Rechtssatz zu den modellierten Paragraphen.

Die Suche ergab zu den Paragraphen 2, 5, 8 Abs 3 und 6 und 15 Abs 2 keine Entscheidung. Die Lesarten (‚soll‘ in § 8 Abs 3, Alternativen
in § 5, Gruppen in § 15) sind deshalb Lesarten und keine Rechtsprechung.

## Annahmen

* § 2 gilt nur für Nutzungsrechte, die mit dem Besitz eines Gutes verbunden sind (Eingabe `mitGut`); sonst sperrt die Gefährdung
  nicht.
* „soll“ in § 8 Abs 3 wird als Obergrenze gelesen (Lesart). Ob die Behörde bei einem Überschreiten die Grenze trotzdem anwenden
  muss, sagt der Text nicht; das Modell nennt nur den Wert.
* Der Deckel des § 8 Abs 3 greift nur, wenn auf dem Ablösungsgrundstück Nutzungen möglich sind, die das urkundlich festgesetzte
  Maß übersteigen (Eingabe `mehr`); sonst gibt § 8 Abs 3 keine Geldentschädigung und nennt keine Grenze (`abs3GreiftNicht`).
* Die vier Ziffern des § 5 sind Alternativen (Lesart; siehe `notwendig`).
* **Drei Monate nach Rechtskraft** (§ 8 Abs 7, § 15 Abs 1): Monate zählen bis zum gleichen Monatstag (bei fehlendem Tag zum
  Monatsletzten). Ob ein Ende am Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, sagt der Text nicht; das Ergebnis
  ist dann die Spanne vom rechnerischen bis zum verschobenen Tag (Lesart).

## Befunde

* **Das Modell antwortet nie `ja`** (`vlbgsag_zulaessig_nie_ja`): § 5 nennt nur eine notwendige Bedingung.
* **Bei mit dem Gutsbesitz verbundenen Rechten sperrt eine Gefährdung nach § 2 die Ablösung**, auch wenn § 5 erfüllt wäre.
* **Die Gegenleistung wird mit 4 Prozent kapitalisiert**: das Kapital ist das 25-fache des Jahreswerts.
* **Der Deckel des § 8 Abs 3 ist die größte ganze Cent-Zahl bis zur Hälfte des Werts** (`halb_groesste`), nur bei Mehrnutzung und ohne
  Zustimmung zu mehr.

## Nicht modelliert

* § 1 bis § 4: Grundsätze, Abtretung von Grund und Boden und deren Auswahl (Sachverständige). § 4 Abs 2: die Ablösung durch Zahlung für den
  den Gutsbedarf übersteigenden Teil ist nicht modelliert; ebenso die Teilbarkeit („insoweit“) der Ablösung in § 5, die nur mit
  einem Betrag für einen Teil der Rechte gedacht ist.
* § 8 Abs 1, 2, 4 und 5 sowie Abs 7 Satz 2: Auswahl des Grundstücks, Restgut, Nutzungsüberlassung, Ortsüblichkeit der Preise und
  die Entscheidung der Behörde, wie der Ausgleichsbetrag ausgefolgt wird. Die gesetzlichen Zinsen und die von der Behörde
  bestimmte Erlagsfrist des § 8 Abs 7 werden nicht gerechnet.
* § 15 Abs 2 Satz 1 (Anlage der Kapitalien) und Abs 3 (Realgericht).
* § 10 bis § 13 und § 16 bis § 36: Lasten, Agrargemeinschaften, Neuregulierung, Behörde und Verfahren, UVP (§§ 43a bis 43h).
* § 26 bis § 35: Bau- und Nutzholz, Holz- und Streuabgaben, Ersatz, Rente und Aufforstung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 5, 8 Abs 3, 6 und 7, 14, 15 Abs 1 und 2 Servituten-Ablösungsgesetz (Vorarlberg): Ablösung in Geld, Genehmigung, Fristen und Deckel | `vlbgsag_zulaessig_nie_ja`, `halb_groesste`

namespace AustrianLawLean.VlbgSAG.Ablosung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)

/-- Ab diesem Tag antwortet das Modell (§§ 2, 5, 8 und 15 gelten in der modellierten Fassung seit 1. Januar 2014 bzw. 1921).
@nicht-modelliert p8/abs1: Auswahl des Grundstücks durch Sachverständige; kein Maßstab in Zahlen.
@nicht-modelliert p8/abs2: Arrondierung und Restgut; die Einlösung des Restgutes ist eine Wertung.
@nicht-modelliert p8/abs4: Überlassung schlagreifer Bestände; das Ermessen über die Nachhaltigkeit ist nicht geregelt.
@nicht-modelliert p8/abs5: Ortsübliche Preise und Zinsfuß durch Sachverständige; keine Zahl im Gesetz.
@nicht-modelliert p8/abs7/satz2: Entscheidung der Behörde über Verwendung oder Ausfolgung; kein Maßstab in Zahlen.
@nicht-modelliert p8/abs7/satz3: Fußnote des RIS zur Fassung, kein Normtext.
@nicht-modelliert p14/abs2/satz2: Fußnote des RIS zur Fassung, kein Normtext.
@nicht-modelliert p15/abs3: Ausfolgung von Kapitalien nur mit Zustimmung des Realgerichtes; Rechte dritter Personen sind Verfahrensfragen. -/
def modellBeginn : Datum := ⟨2014, 1, 1⟩

/-- Drei Monate nach Rechtskraft der Ablösungsurkunde (`rechtskraft`), mit offener Verschiebung: Spanne vom rechnerischen bis
zum nach § 33 Abs 2 AVG verschobenen Tag. `none` für eine Rechtskraft vor dem 1. Jänner 2014. -/
def dreiMonateNachRechtskraft (rechtskraft : Datum) : Option Fristende.Ende :=
  if Datum.lt rechtskraft modellBeginn then none else
  let r := rechtskraft.plusMonate 3
  some (Fristende.Ende.aus r.toTag (Fristende.fristendeAvg33 r).toTag)

/-- § 8 Abs 7 Satz 1: Fälligkeit des Ausgleichsbetrags bei der Abtretung von Grund, drei Monate nach Rechtskraft. @key p8/abs7/satz1 -/
def faelligkeitAusgleich (rechtskraft : Datum) : Option Fristende.Ende := dreiMonateNachRechtskraft rechtskraft

/-- § 15 Abs 1: Die Ablösungsbeträge in Geld sind binnen drei Monaten nach Rechtskraft bei der Behörde zu erlegen. @key p15/abs1 -/
def erlagEnde (rechtskraft : Datum) : Option Fristende.Ende := dreiMonateNachRechtskraft rechtskraft

/-- § 15 Abs 1: Rechtskraft am 2. März 2026: Ende am 2. Juni. Am 5. Februar: der 5. Mai. Rechtskraft am 6. März 2026: der 6. Juni
ist ein Samstag, offen bis Montag, 8. Juni. Vor 2014 keine Antwort. -/
theorem vlbg_erlag_frist :
    erlagEnde ⟨2026, 3, 2⟩ = some (.am (Datum.toTag ⟨2026, 6, 2⟩)) ∧
    faelligkeitAusgleich ⟨2026, 2, 5⟩ = some (.am (Datum.toTag ⟨2026, 5, 5⟩)) ∧
    erlagEnde ⟨2026, 3, 6⟩ = some (.offen (Datum.toTag ⟨2026, 6, 6⟩) (Datum.toTag ⟨2026, 6, 8⟩)) ∧
    erlagEnde ⟨2013, 12, 31⟩ = none ∧
    erlagEnde ⟨2014, 1, 1⟩ = some (.am (Datum.toTag ⟨2014, 4, 1⟩)) := by
  decide +kernel

/-- Wie der Ablösungsbetrag bei der Ablösung in Geld bestimmt wird (§ 14). -/
inductive Betragsweg where
  /-- Kein Übereinkommen: Die Behörde setzt den Betrag nach einem Sachverständigengutachten fest. -/
  | behoerdeSetztFest
  /-- Übereinkommen: Es braucht die behördliche Genehmigung. -/
  | genehmigungNoetig
  /-- Übereinkommen, das die Behörde ablehnen darf (Verschleuderung nach den Sachverständigen). -/
  | genehmigungVersagbar
  /-- Ob ein Übereinkommen vorliegt, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 14 Abs 1 und 2: `uebereinkommen`: Die Parteien haben sich über den Betrag geeinigt; `verschleuderung`: Nach dem Ausspruch
der Sachverständigen wäre der Betrag derart niedrig, dass dies einer Verschleuderung gleichkäme. Die Genehmigung „kann“ dann
versagt werden (Ermessen). Ohne diese Feststellung sagt der Text über eine Versagung nichts. @key p14/abs1
@key p14/abs2 -/
def ablosungsbetrag (uebereinkommen verschleuderung : Wertung) : Betragsweg :=
  match uebereinkommen with
  | .nein => .behoerdeSetztFest
  | .offen => .offen
  | .ja => if verschleuderung = .ja then .genehmigungVersagbar else .genehmigungNoetig

/-- § 14: Ohne Übereinkommen setzt die Behörde fest, gleich wie niedrig ein Betrag wäre; mit Übereinkommen braucht es immer die
Genehmigung, versagbar nur, wenn die Verschleuderung festgestellt ist. @key p14/abs2 -/
theorem vlbg_uebereinkommen_genehmigung :
    ablosungsbetrag .nein .ja = .behoerdeSetztFest ∧ ablosungsbetrag .nein .nein = .behoerdeSetztFest ∧
    ablosungsbetrag .ja .ja = .genehmigungVersagbar ∧ ablosungsbetrag .ja .nein = .genehmigungNoetig ∧
    ablosungsbetrag .ja .offen = .genehmigungNoetig ∧ ablosungsbetrag .offen .ja = .offen := by
  decide

/-- § 8 Abs 6: Das Kapital in Cent, das ein Jahreswert von `j` Cent bei 4 Prozent ergibt, ist `j · 100 / 4`, also `j · 25`.
Die Division geht ohne Rest auf; eine Rundung ist nicht nötig. Beispiel: 1 000 Euro im Jahr ergeben 25 000 Euro. @key p8/abs6 -/
def kapitalAusJahreswert (j : Nat) : Nat := j * 25

/-- § 8 Abs 6: Vier Prozent des Kapitals ergeben wieder den Jahreswert, in Cent mal 100 (ausgewiesen: folgt aus der Definition). @key p8/abs6 -/
theorem vier_prozent (j : Nat) : kapitalAusJahreswert j * 4 = j * 100 := by
  unfold kapitalAusJahreswert; omega

/-- Ein Jahreswert von 1 000 Euro (100 000 Cent) ergibt 25 000 Euro (2 500 000 Cent), und vier Prozent davon sind wieder 1 000 Euro. -/
example : kapitalAusJahreswert 100000 = 2500000 ∧ 2500000 * 4 / 100 = 100000 := by decide

/-- Der Deckel des § 8 Abs 3: die Hälfte, eine höhere Ausgleichung, die die Berechtigten zustimmen, § 8 Abs 3 greift nicht (keine
Mehrnutzung) oder offen. -/
inductive Deckel where
  | halb (betrag : Nat)
  | hoehereAusgleichung
  | abs3GreiftNicht
  | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 3 Satz 1: Die Geldentschädigung an den Verpflichteten soll die Hälfte des Wertes der abgelösten Rechte nicht übersteigen,
außer die Berechtigten stimmen einer höheren Ausgleichung zu. Die Grenze gilt nur, wenn auf dem Ablösungsgrundstück Nutzungen möglich
sind, die das urkundlich festgesetzte Maß übersteigen (`mehr`, Eingabe). `zustimmung` ist die Zustimmung der Berechtigten bzw. der
Mehrheit. `wert` ist der Wert in Cent (Gutachten, § 8 Abs 5). Der Deckel rundet nicht: die größte ganze Cent-Zahl, die nicht über der
Hälfte liegt, ist `wert / 2`. Lesart: „soll“ als Obergrenze (siehe Annahmen). @key p8/abs3 -/
def deckel (wert : Nat) (mehr zustimmung : Wertung) : Deckel :=
  match mehr with
  | .nein => .abs3GreiftNicht
  | .offen => .offen
  | .ja =>
    match zustimmung with
    | .nein => .halb (wert / 2)
    | .ja => .hoehereAusgleichung
    | .offen => .offen

/-- § 8 Abs 3: Stimmen die Berechtigten einer höheren Ausgleichung zu, gilt der Deckel nicht. @key p8/abs3 -/
theorem zustimmung_hebt_deckel (wert : Nat) : deckel wert .ja .ja = .hoehereAusgleichung := rfl

/-- § 8 Abs 3: Ohne Mehrnutzung greift der Absatz nicht. @key p8/abs3 -/
theorem ohne_mehrnutzung_kein_deckel (wert : Nat) (z : Wertung) : deckel wert .nein z = .abs3GreiftNicht := by
  cases z <;> rfl

/-- § 8 Abs 3: Der Deckel ist scharf: Die halbe Cent-Zahl wird nicht überschritten, und ein Cent mehr wäre zu viel.
Beispiel: Bei 101 Cent liegt die Grenze bei 50 Cent. @key p8/abs3 -/
theorem halb_groesste (w h : Nat) (e : deckel w .ja .nein = .halb h) : 2 * h ≤ w ∧ w < 2 * (h + 1) := by
  simp only [deckel, Deckel.halb.injEq] at e
  constructor <;> omega

example : deckel 101 .ja .nein = .halb 50 ∧ deckel 101 .nein .nein = .abs3GreiftNicht ∧ deckel 101 .ja .offen = .offen := by
  decide

/-- Die Fälle des § 5 Z 1 bis 4 für ein Nutzungsrecht. Jede Ziffer ist eine Wertung, weil die Tatsachen (Kulturzustand, Betriebsaufgabe,
Entbehrlichkeit, Ersatz) und ihre Beurteilung nicht im Modell liegen. Eine Ziffer ohne Angabe gibt es nicht. -/
structure Ausloesung where
  /-- Z 1: das belastete Grundstück ist dauernd außerstande, die Bezüge zu decken (ohne Verschulden des Verpflichteten). -/
  z1 : Wertung
  /-- Z 2: das berechtigte Gut hat als Betriebstätte aufgehört oder wird dem Betrieb dauernd entzogen. -/
  z2 : Wertung
  /-- Z 3: die Rechte sind für den ungefährdeten Betrieb dauernd entbehrlich (§ 4). -/
  z3 : Wertung
  /-- Z 4: die Rechte verlieren durch dauernden Ersatz ihre Notwendigkeit. -/
  z4 : Wertung

/-- § 5 Einleitung: Die Ablösung in Geld „darf nur dann und insoweit eintreten“, wenn ein Fall der Ziffern 1 bis 4 zutrifft.
Lesart: Die Ziffern sind Alternativen (§ 15 Abs 2 ordnet sie in zwei Gruppen, nicht alle zugleich). „Nur dann“ nennt eine notwendige
Bedingung: Ein Ja aus den Ziffern macht die Ablösung nicht zulässig. Das Ergebnis ist `nein`, wenn alle vier `nein` sind, sonst
`offen`. @key p5 -/
def notwendig (a : Ausloesung) : Wertung :=
  if oder a.z1 (oder a.z2 (oder a.z3 a.z4)) = .nein then .nein else .offen

/-- § 5: Die Voraussetzungen der Ziffern 1 bis 4 sind nur notwendig, deshalb wird nie `ja` daraus. @key p5 -/
theorem notwendig_nie_ja (a : Ausloesung) : notwendig a ≠ .ja := by
  unfold notwendig; split <;> decide

/-- § 5: Sind alle vier Ziffern feststehend nicht erfüllt, ist die Ablösung in Geld ausgeschlossen. @key p5 -/
theorem alle_nein (z1 z2 z3 z4 : Wertung) (h : z1 = .nein ∧ z2 = .nein ∧ z3 = .nein ∧ z4 = .nein) :
    notwendig ⟨z1, z2, z3, z4⟩ = .nein := by
  obtain ⟨rfl, rfl, rfl, rfl⟩ := h
  rfl

/-- § 5: Ein Ja bei Ziffer 1 allein reicht nicht; die Frage bleibt offen (ausgewiesen: folgt aus der Definition). @key p5 -/
theorem ein_ja_reicht_nicht : notwendig ⟨.ja, .nein, .nein, .nein⟩ = .offen := rfl

/-- Verknüpfung nach Kleene: Ist `und x y` ja, dann ist auch `y` ja. -/
theorem und_ja_rechts (x y : Wertung) (h : und x y = .ja) : y = .ja := by
  revert h; cases x <;> cases y <;> decide

/-- § 2 Satz 1 und § 5: Ist die Ablösung in Geld zulässig? Eine Gefährdung der Wirtschaft oder der Landeskultur sperrt sie, sofern § 2
überhaupt gilt (`mitGut`); sonst ist sie nur zulässig, wenn § 5 erfüllt ist. Das Ergebnis ist nie `ja`: die Voraussetzungen des § 5 sind
notwendig. @key p2 -/
def zulaessig (mitGut gefaehrdet : Wertung) (a : Ausloesung) : Wertung :=
  und (nicht (und mitGut gefaehrdet)) (notwendig a)

/-- § 2: Ist das Gut betroffen und die Gefährdung festgestellt, ist die Ablösung ausgeschlossen. @key p2 -/
theorem gefaehrdung_sperrt (a : Ausloesung) : zulaessig .ja .ja a = .nein := rfl

/-- Das Modell antwortet nie `ja`: § 5 nennt nur notwendige Voraussetzungen. Die Ablösung nach § 4 Abs 2 ist nicht erfasst. @key p2 -/
theorem vlbgsag_zulaessig_nie_ja (m g : Wertung) (a : Ausloesung) : zulaessig m g a ≠ .ja := by
  intro h
  exact notwendig_nie_ja a (und_ja_rechts _ _ h)

/-- Beispiele: Gefährdung sperrt; ohne Bezug zum Gut gilt § 2 nicht; ein Ja bei Ziffer 1 allein bleibt offen. -/
example : zulaessig .nein .ja ⟨.nein, .nein, .nein, .nein⟩ = .nein ∧
    zulaessig .nein .ja ⟨.ja, .nein, .nein, .nein⟩ = .offen ∧
    zulaessig .ja .nein ⟨.ja, .nein, .nein, .nein⟩ = .offen := by decide

/-- Vor dem 1. Jänner 2014 antwortet das Modell nicht (`none`). -/
def zulaessigAm (stichtag : Datum) (m g : Wertung) (a : Ausloesung) : Option Wertung :=
  if Datum.lt stichtag modellBeginn then none else some (zulaessig m g a)

example : zulaessigAm ⟨2013, 12, 31⟩ .nein .nein ⟨.ja, .nein, .nein, .nein⟩ = none ∧
    zulaessigAm ⟨2014, 1, 1⟩ .nein .nein ⟨.ja, .nein, .nein, .nein⟩ = some .offen := by decide

/-- Die beiden Gruppen des § 15 Abs 2: Z 1 für § 5 Punkt 2 und 3, Z 2 für § 5 Punkt 1 und 4. -/
inductive Gruppe where
  | punkt23
  | punkt14
  deriving DecidableEq, Repr

/-- Die Verwendungen des § 15 Abs 2 Z 1 lit a bis e und Z 2 lit a bis c. -/
inductive Verwendung where
  | zukaufFuerGut
  | verbesserung
  | erbabfindung
  | hypothekTilgung
  | anschaffung
  | zukaufGleicherZweck
  | melioration
  | sonstigerErsatz
  deriving DecidableEq, Repr

/-- § 15 Abs 2: Ist die Verwendung für die Gruppe erlaubt? Z 2 sagt „aber ausschließlich nur“: Gruppe 14 darf nur
Z 2 lit a bis c; Gruppe 23 nennt Z 1 lit a bis e. Die Zwecke der Gruppe 14 sind nur zulässig, wenn sie den Bedingungen des Textes genügen
(„demselben Zwecke dienen“, „geeignet sind“, „dauernden Ersatz“): das ist eine Wertung (`offen`), kein Ja. Die Anschaffung dauernden Charakters (Z 1 lit e) hängt davon ab, dass der Betrieb
„erleichtert, verbessert oder ertragreicher gemacht“ wird: das ist eine Wertung (`offen`). `ja` heißt nur: ein zulässiger Zweck; die
Bewilligung (Zustimmung des Realgerichtes, Abs 3; „Geschwister des Übernehmers“, „bereits“ lastende Hypotheken) ist nicht geprüft.
Z 1 hat kein „ausschließlich“: ein Zukauf für das Gut und eine Melioration (Verbesserung) fallen auch in Gruppe 23; der sonstige
dauernde Ersatz bleibt dort offen. @key p15/abs2 -/
def verwendung : Gruppe → Verwendung → Wertung
  | .punkt23, .anschaffung => .offen
  | .punkt23, .sonstigerErsatz => .offen
  | .punkt23, _ => .ja
  | .punkt14, .zukaufGleicherZweck => .offen
  | .punkt14, .melioration => .offen
  | .punkt14, .sonstigerErsatz => .offen
  | .punkt14, _ => .nein

/-- § 15 Abs 2 Z 2 „aber ausschließlich nur“: Die Erbabfindung ist bei Gruppe 14 ausgeschlossen. @key p15/abs2 -/
theorem erbabfindung_nicht_punkt14 : verwendung .punkt14 .erbabfindung = .nein := rfl

/-- § 15 Abs 2 Z 2: Die Tilgung von Hypotheken ist bei Gruppe 14 ausgeschlossen. @key p15/abs2 -/
theorem hypothek_nicht_punkt14 : verwendung .punkt14 .hypothekTilgung = .nein := rfl

/-- § 15 Abs 2 Z 1 lit e: Die Anschaffung ist nur mit der Wertung über den Betrieb offen, nicht ja. @key p15/abs2 -/
theorem anschaffung_offen : verwendung .punkt23 .anschaffung = .offen := rfl

/-- Die Gegenleistung ist ein Kapital aus dem Jahreswert (vier Prozent), Beispiel: 1 000 Euro ergeben 25 000 Euro. -/
example : kapitalAusJahreswert 100000 = 2500000 := by decide

end AustrianLawLean.VlbgSAG.Ablosung
