import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Notare: Aktszeugen beim Notariatsakt und Beglaubigung von Unterschriften (§§ 56, 57, 79 NO)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (§ 79 Abs 2b geprüft am 24. Dezember 2026), CC BY 4.0. Notariatsordnung (NO) § 56 (`NOR40263742`), § 57 (`NOR40015706`), § 79 (`NOR40280249`, in Kraft seit 1. August 2026), § 189 Abs 23 (`NOR40280325`).
Keiner der drei Paragraphen hat eine kundgemachte spätere Fassung (abgefragt mit `--datum 2029-06-01`: dieselben Dokumentnummern).

Zitate:
* **§ 56 Abs 1 NO:** „Die Beiziehung von zwei Aktszeugen ist notwendig, wenn 1. ein Notariatsakt über einen Erbvertrag oder eine andere letztwillige Anordnung errichtet wird, 2. eine der Parteien nicht schreiben kann oder der Sprache, in welcher der Akt aufgenommen wird, nicht kundig ist, oder 3. eine der Parteien blind, gehörlos, hochgradig hörbehindert oder sprachbehindert ist.“
* **§ 56 Abs 2 und 3 NO:** „Statt der beiden Zeugen kann auch ein zweiter Notar zugezogen werden. […] Es ist den Parteien unbenommen, auch in anderen als den obenbezeichneten Fällen der Errichtung eines Notariatsactes Zeugen zuzuziehen.“
* **§ 57 Abs 1 NO:** „Die Aktszeugen müssen mindestens 18 Jahre alt und dem Notar persönlich bekannt sein, oder es muß ihre Identität auf die im § 55 Abs. 1 beschriebene Art bestätigt werden.“
* **§ 57 Abs 2 NO (Anfang):** „Die Actszeugen müssen außer dem im §. 65 bezeichneten Falle die Sprache verstehen, in welcher der Act aufgenommen wird, […]“
* **§ 57 Abs 3 NO:** „Ausgeschlossen von der Mitwirkung als Actszeugen sind: a) Diejenigen, welche nach ihrer Körper- oder Geistesbeschaffenheit ein Zeugniß abzugeben unvermögend sind; b) diejenigen Personen, welchen entweder selbst ein Vortheil aus dem Acte zugedacht ist, oder die mit einer bei dem Acte betheiligten oder darin begünstigten Person oder mit dem Notare in einem der im §. 33 bezeichneten Verhältnisse stehen.“
* **§ 79 Abs 1 NO:** „Der Notar kann die Echtheit einer händischen Unterschrift (firmenmäßigen Zeichnung) oder eines Handzeichens auf einer Papierurkunde beziehungsweise die Echtheit einer elektronischen Signatur (firmenmäßigen Zeichnung) auf einer elektronisch errichteten Urkunde beurkunden, wenn die Partei 1. ihre Identität und gegebenenfalls auch ihr Geburtsdatum durch eines der im § 55 genannten Mittel ausweist, 2. dem Notar gegenüber erklärt, dass sie den Inhalt der Urkunde kennt und deren Unterfertigung (Signierung) frei von Zwang erfolgt, 3. im Falle der Verwendung einer elektronischen Signatur auch nachweist, dass die elektronische Signatur ihr zugeordnet ist, und 4. sie die Unterschrift oder das Handzeichen beziehungsweise die Signatur vor dem Notar setzt oder ausdrücklich anerkennt, dass die Unterschrift oder das Handzeichen oder die Signatur von ihr stammt.“
* **§ 79 Abs 2b NO:**
  * § 79 Abs 2b Satz 1: „Unter der Voraussetzung, dass sowohl der Inhalt des Zertifikats nach Abs. 2a Z 2 als auch die Erklärung nach Abs. 2a Z 3 von dem die Beurkundung dieser Erklärung vornehmenden Notar im Urkundenarchiv des österreichischen Notariats nach § 140e gespeichert werden, können auf deren Grundlage auch andere Notare Beurkundungen nach Abs. 2a vornehmen, dies nach Maßgabe der technischen und organisatorischen Möglichkeiten.“
  * § 79 Abs 2b Satz 2: „Abs. 2a zweiter Satz gilt mit der Maßgabe, dass die beglaubigte Vollmacht entweder bei dem die Beurkundung vornehmenden Notar aufliegt oder im Urkundenarchiv des österreichischen Notariats gespeichert ist.“
* **§ 189 Abs 23 NO:** „§ 79 Abs. 2b ist auf Beurkundungen anzuwenden, die nach dem 31. Juli 2026 vorgenommen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NO §56"` (3 Treffer) und `"NO §79"` (11 Treffer, die ersten zehn gelesen) beim OGH.
* **OGH RS0070947:** Zu § 56 Abs 1 Z 3: »Als blind im Sinne dieses Gesetzes ist anzusehen, wer die Dinge der Außenwelt nicht mehr wahrnimmt.« Das Modell nimmt die Behinderung deshalb als Parameter, nicht als Rechenregel.
* **OGH RS0029461:** Für die Erklärung, auf eine erbrechtliche Rechtsnachfolge aus dem Berufungsgrund der gewillten Erbfolge zu verzichten, genügt »die Einhaltung der Formvorschriften des § 551 ABGB, hingegen ist die Zuziehung von Aktzeugen oder eines zweiten Notars im Sinn des § 56 NO nicht erforderlich.« (Fall der Erbverzichtserklärung; nicht im Modell.)
* **OGH RS0040482:** »Die auf eine Privaturkunde gesetzte notarielle Beurkundung der Unterschrift ist eine öffentliche Urkunde. Dagegen ist der Beweis der Unrichtigkeit des bezeugten Vorganges zulässig.« Der Satz betrifft die Beweiskraft und steht außerhalb des Modells.

## Befunde

* Bei einem **Erbvertrag oder einer anderen letztwilligen Anordnung** sind Aktszeugen (oder ein zweiter Notar) in jedem Fall notwendig (`letztwillig_immer_zeugen`); in den anderen Fällen ist die Beiziehung nicht notwendig, aber nach Abs 3 den Parteien unbenommen: das Modell sagt „nicht notwendig“, nicht „unzulässig“ (`beiziehung`).
* Ein **Zeuge unter 18 Jahren** ist nie geeignet, auch wenn alles andere stimmt (`unter_18_nie_geeignet`); ein Zeuge, dem aus dem Akt ein Vorteil zugedacht ist, ebenso (`vorteil_schliesst_aus`).
* Die **Beglaubigung** setzt bei Papierurkunden drei, bei elektronischen Urkunden vier Voraussetzungen voraus (`beglaubigung_papier_drei`, `beglaubigung_elektronisch_vier`).
* Seit August 2026 kann ein anderer Notar die Echtheit auf Grund des im Urkundenarchiv gespeicherten Zertifikats und der Erklärung
  beurkunden (`beurkundung_anderer_notar_beispiele`).
* Sätze, die nur Definitionen entfalten (ausgewiesen): `unter_18_nie_geeignet`, `vorteil_schliesst_aus`, `beglaubigung_papier_drei`, `beglaubigung_elektronisch_vier`, `letztwillig_immer_zeugen`.

## Annahmen und Lesarten

* **Zeugen:** „dem Notar persönlich bekannt“ oder Identität bestätigt nach § 55 Abs 1 werden zu einem Parameter zusammengefasst (`identitaetGesichert`). Die Verhältnisse des § 33 NO (Verwandtschaft usw.) sind ein Parameter (`verhaeltnisNachParagraph33`).
* **Beglaubigung:** Das Modell prüft nur die vier Voraussetzungen des Abs 1; ob ein Mittel nach § 55 ausreicht, ist Parameter. Die Erleichterungen für Vertreter von Gebietskörperschaften (Abs 2 und 2a) und das Beurkundungsregister sind nicht modelliert; von Abs 2b nur
  die Beurkundung durch andere Notare (Zertifikatsinhalt und Erklärung im Archiv).
* Die Beiziehung der Zeugen ist nach § 56 Abs 1 „notwendig“; das ist eine Voraussetzung der Gültigkeit des Notariatsakts; welche Rechtsfolge das Fehlen der Zeugen hat, regelt § 56 nicht (Nichtigkeit oder Unwirksamkeit ist nicht modelliert).

## Nicht modelliert

* Die Anforderung, dass einer der Zeugen lesen und schreiben können muss (§ 57 Abs 2), die Ausnahme des § 65, die Aufnahme des Notariatsakts im Übrigen (§§ 52 ff), die Beglaubigung nach Abs 2, 2a, 3 bis 6, die Pflicht der Österreichischen Notariatskammer, den Zugriff nach Abs 2b zu ermöglichen, und die disziplinären Folgen (RS0056621 und andere).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56, 57, 79 NO (Aktszeugen, Ausschlussgründe, Beglaubigung von Unterschriften auf Papier und elektronisch) | `letztwillig_immer_zeugen`, `unter_18_nie_geeignet`, `beglaubigung_papier_drei`, `beglaubigung_elektronisch_vier`, `beurkundung_anderer_notar_beispiele`

namespace AustrianLawLean.NO.Beurkundung

/-! ## Aktszeugen (§§ 56, 57 NO) -/

/-- Wer bei einem Notariatsakt mitwirkt, soweit § 56 Abs 1 NO es unterscheidet. -/
structure Akt where
  /-- Z 1: Erbvertrag oder andere letztwillige Anordnung. -/
  letztwillig : Bool
  /-- Z 2: eine Partei kann nicht schreiben oder ist der Sprache des Akts nicht kundig. -/
  schreibOderSprachunkundig : Bool
  /-- Z 3: eine Partei ist blind, gehörlos, hochgradig hörbehindert oder sprachbehindert. -/
  behinderung : Bool
  deriving DecidableEq, Repr

/-- Beiziehung von Zeugen bei einem Notariatsakt (§ 56 NO). -/
inductive Beiziehung where
  /-- „Notwendig“: zwei Aktszeugen oder statt ihrer ein zweiter Notar (Abs 1 und 2). -/
  | zweiZeugenOderZweiterNotar
  /-- Nicht notwendig; Abs 3: den Parteien unbenommen. -/
  | nichtNotwendig
  deriving DecidableEq, Repr

/-- § 56 Abs 1 NO: Zwei Aktszeugen (oder ein zweiter Notar) sind notwendig, wenn eine der drei Ziffern zutrifft. -/
def beiziehung (a : Akt) : Beiziehung :=
  if a.letztwillig || a.schreibOderSprachunkundig || a.behinderung then .zweiZeugenOderZweiterNotar else .nichtNotwendig

/-- (ausgewiesen: entfaltet `beiziehung`) Bei einem Erbvertrag oder einer anderen letztwilligen Anordnung sind Zeugen immer notwendig. -/
theorem letztwillig_immer_zeugen (a : Akt) (h : a.letztwillig = true) : beiziehung a = .zweiZeugenOderZweiterNotar := by
  simp [beiziehung, h]

/-- Eine Person, die als Aktszeuge in Betracht kommt. -/
structure Zeuge where
  /-- Alter in Jahren. -/
  alter : Nat
  /-- Dem Notar persönlich bekannt oder die Identität nach § 55 Abs 1 bestätigt (§ 57 Abs 1). -/
  identitaetGesichert : Bool
  /-- Versteht die Sprache, in der der Akt aufgenommen wird (§ 57 Abs 2, Regelfall ohne § 65). -/
  verstehtSprache : Bool
  /-- Nach Körper- und Geistesbeschaffenheit fähig, ein Zeugnis abzugeben (§ 57 Abs 3 lit a). -/
  zeugnisfaehig : Bool
  /-- Dem Zeugen ist selbst ein Vorteil aus dem Akt zugedacht (§ 57 Abs 3 lit b). -/
  vorteilAusAkt : Bool
  /-- Der Zeuge steht in einem der in § 33 NO bezeichneten Verhältnisse zu Beteiligten, Begünstigten oder dem Notar (§ 57 Abs 3 lit b). -/
  verhaeltnisNachParagraph33 : Bool
  deriving DecidableEq, Repr

/-- Gründe, aus denen ein Zeuge nicht geeignet ist (§ 57 Abs 1 bis 3 NO). -/
inductive Ausschlussgrund where
  /-- Jünger als 18 Jahre. -/
  | unter18
  /-- Weder persönlich bekannt noch Identität bestätigt. -/
  | identitaetNichtGesichert
  /-- Versteht die Sprache nicht. -/
  | sprachunkundig
  /-- Nicht zeugnisfähig. -/
  | nichtZeugnisfaehig
  /-- Vorteil aus dem Akt zugedacht. -/
  | vorteilAusAkt
  /-- Verhältnis nach § 33. -/
  | verhaeltnis
  deriving DecidableEq, Repr

/-- § 57 Abs 1 bis 3 NO: Die Gründe, aus denen ein Zeuge nicht geeignet ist. -/
def ausschlussgruende (z : Zeuge) : List Ausschlussgrund :=
  (if z.alter < 18 then [.unter18] else []) ++
  (if z.identitaetGesichert then [] else [.identitaetNichtGesichert]) ++
  (if z.verstehtSprache then [] else [.sprachunkundig]) ++
  (if z.zeugnisfaehig then [] else [.nichtZeugnisfaehig]) ++
  (if z.vorteilAusAkt then [.vorteilAusAkt] else []) ++
  (if z.verhaeltnisNachParagraph33 then [.verhaeltnis] else [])

/-- Der Zeuge ist geeignet, wenn kein Ausschlussgrund vorliegt. -/
def geeignet (z : Zeuge) : Bool := (ausschlussgruende z).isEmpty

/-- (ausgewiesen: entfaltet `geeignet`) Wer jünger als 18 Jahre ist, ist nie geeignet (Abs 1). -/
theorem unter_18_nie_geeignet (z : Zeuge) (h : z.alter < 18) : geeignet z = false := by
  simp [geeignet, ausschlussgruende, h]

/-- (ausgewiesen: entfaltet `geeignet`) Wem aus dem Akt ein Vorteil zugedacht ist, ist ausgeschlossen (Abs 3 lit b). -/
theorem vorteil_schliesst_aus (z : Zeuge) (h : z.vorteilAusAkt = true) : geeignet z = false := by
  simp [geeignet, ausschlussgruende, h]

/-! ## Beglaubigung von Unterschriften (§ 79 Abs 1 NO) -/

/-- Form der Urkunde: Papier (Unterschrift, Handzeichen) oder elektronisch (Signatur). -/
inductive Urkundenform where
  /-- Papierurkunde mit händischer Unterschrift oder Handzeichen. -/
  | papier
  /-- Elektronisch errichtete Urkunde mit elektronischer Signatur. -/
  | elektronisch
  deriving DecidableEq, Repr

/-- Was die Partei gegenüber dem Notar tut. -/
structure Partei where
  /-- Z 1: Identität (und gegebenenfalls Geburtsdatum) durch ein Mittel nach § 55 ausgewiesen. -/
  identitaetAusgewiesen : Bool
  /-- Z 2: erklärt, den Inhalt zu kennen und dass die Unterfertigung frei von Zwang erfolgt. -/
  erklaertKenntnisUndFreiheit : Bool
  /-- Z 3: weist nach, dass die elektronische Signatur ihr zugeordnet ist. -/
  signaturZugeordnetNachgewiesen : Bool
  /-- Z 4: setzt die Unterschrift vor dem Notar oder erkennt sie ausdrücklich als ihre an. -/
  setztOderErkennt : Bool
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des § 79 Abs 1 NO (Z 1 bis 4). -/
inductive Voraussetzung where
  /-- Z 1. -/
  | identitaet
  /-- Z 2. -/
  | erklaerung
  /-- Z 3 (nur bei elektronischer Signatur). -/
  | signaturZuordnung
  /-- Z 4. -/
  | setztOderErkennt
  deriving DecidableEq, Repr

/-- § 79 Abs 1 NO: Nicht erfüllte Voraussetzungen der Beglaubigung. Z 3 gilt nur „im Falle der Verwendung einer elektronischen Signatur“. -/
def fehlendeVoraussetzungen (f : Urkundenform) (p : Partei) : List Voraussetzung :=
  (if p.identitaetAusgewiesen then [] else [.identitaet]) ++
  (if p.erklaertKenntnisUndFreiheit then [] else [.erklaerung]) ++
  (if f == .elektronisch && !p.signaturZugeordnetNachgewiesen then [.signaturZuordnung] else []) ++
  (if p.setztOderErkennt then [] else [.setztOderErkennt])

/-- Ergebnis der Prüfung, ob der Notar beglaubigen kann. -/
inductive Beglaubigung where
  /-- Alle Voraussetzungen des Abs 1 sind erfüllt: der Notar „kann beurkunden“. -/
  | moeglich
  /-- Mindestens eine Voraussetzung fehlt (kein Ergebnis über die Folgen, nur: der Notar kann nach Abs 1 nicht beurkunden). -/
  | nichtMoeglich (fehlt : List Voraussetzung)
  deriving DecidableEq, Repr

/-- § 79 Abs 1 NO: Beglaubigung möglich, wenn keine Voraussetzung fehlt. -/
def beglaubigung (f : Urkundenform) (p : Partei) : Beglaubigung :=
  match fehlendeVoraussetzungen f p with
  | [] => .moeglich
  | l => .nichtMoeglich l

/-- (ausgewiesen: entfaltet `fehlendeVoraussetzungen`) Bei der Papierurkunde ist Z 3 nie Voraussetzung: es sind drei Voraussetzungen. -/
theorem beglaubigung_papier_drei (p : Partei) : .signaturZuordnung ∉ fehlendeVoraussetzungen .papier p := by
  simp [fehlendeVoraussetzungen]

/-- (ausgewiesen: entfaltet `fehlendeVoraussetzungen`) Bei der elektronischen Urkunde fehlt die Zuordnung der Signatur genau dann, wenn sie nicht nachgewiesen ist: vier Voraussetzungen. -/
theorem beglaubigung_elektronisch_vier (p : Partei) :
    .signaturZuordnung ∈ fehlendeVoraussetzungen .elektronisch p ↔ p.signaturZugeordnetNachgewiesen = false := by
  cases h : p.signaturZugeordnetNachgewiesen <;> simp [fehlendeVoraussetzungen, h]

example :
    beiziehung ⟨true, false, false⟩ = .zweiZeugenOderZweiterNotar ∧ beiziehung ⟨false, true, false⟩ = .zweiZeugenOderZweiterNotar ∧
    beiziehung ⟨false, false, true⟩ = .zweiZeugenOderZweiterNotar ∧ beiziehung ⟨false, false, false⟩ = .nichtNotwendig := by
  decide

example :
    geeignet ⟨18, true, true, true, false, false⟩ = true ∧ geeignet ⟨17, true, true, true, false, false⟩ = false ∧
    ausschlussgruende ⟨17, false, true, true, true, false⟩ = [.unter18, .identitaetNichtGesichert, .vorteilAusAkt] := by
  decide

example :
    beglaubigung .papier ⟨true, true, false, true⟩ = .moeglich ∧ beglaubigung .elektronisch ⟨true, true, false, true⟩ = .nichtMoeglich [.signaturZuordnung] ∧
    beglaubigung .elektronisch ⟨true, true, true, true⟩ = .moeglich ∧ beglaubigung .papier ⟨false, true, false, false⟩ = .nichtMoeglich [.identitaet, .setztOderErkennt] := by
  decide

/-! ## Beurkundung durch andere Notare (§ 79 Abs 2b NO) -/

/-- Was für die Beurkundung durch einen anderen Notar vorliegt. -/
structure Grundlage2b where
  /-- Inhalt des Zertifikats (Abs 2a Z 2) von dem Notar, der die Erklärung beurkundet hat, im Urkundenarchiv gespeichert. -/
  zertifikatImArchiv : Bool
  /-- Erklärung (Abs 2a Z 3) von diesem Notar im Urkundenarchiv gespeichert. -/
  erklaerungImArchiv : Bool
  /-- Nach Maßgabe der technischen und organisatorischen Möglichkeiten (Wertung). -/
  technischMoeglich : AustrianLawLean.Grundlagen.Wertung.Wertung
  /-- Handelt es sich um einen Handlungsbevollmächtigten (Abs 2a zweiter Satz)? -/
  handlungsbevollmaechtigter : Bool
  /-- Beglaubigte Vollmacht liegt beim beurkundenden Notar auf oder ist im Urkundenarchiv gespeichert. -/
  vollmachtAufliegendOderGespeichert : Bool
  deriving DecidableEq, Repr

/-- § 79 Abs 2b mit § 189 Abs 23: Kann ein anderer Notar auf Grundlage des gespeicherten Zertifikats und der Erklärung nach Abs 2a beurkunden?
    `none` für Beurkundungen bis 31. Juli 2026. `.nein` heißt nur, dass Abs 2b es nicht erlaubt. -/
def andererNotar79Abs2b (tag : AustrianLawLean.Grundlagen.Datum) (g : Grundlage2b) : Option AustrianLawLean.Grundlagen.Wertung.Wertung :=
  open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung in
  if Datum.le tag ⟨2026, 7, 31⟩ then none
  else some (Wertung.und (Wertung.ofBool (g.zertifikatImArchiv && g.erklaerungImArchiv &&
    (!g.handlungsbevollmaechtigter || g.vollmachtAufliegendOderGespeichert))) g.technischMoeglich)

theorem beurkundung_anderer_notar_beispiele :
    andererNotar79Abs2b ⟨2026, 7, 31⟩ ⟨true, true, .ja, false, false⟩ = none ∧
    andererNotar79Abs2b ⟨2026, 8, 1⟩ ⟨true, true, .ja, false, false⟩ = some .ja ∧
    andererNotar79Abs2b ⟨2026, 8, 1⟩ ⟨false, true, .ja, false, false⟩ = some .nein ∧
    andererNotar79Abs2b ⟨2026, 8, 1⟩ ⟨true, false, .ja, false, false⟩ = some .nein ∧
    andererNotar79Abs2b ⟨2026, 8, 1⟩ ⟨true, true, .offen, false, false⟩ = some .offen ∧
    andererNotar79Abs2b ⟨2026, 8, 1⟩ ⟨true, true, .nein, false, false⟩ = some .nein ∧
    andererNotar79Abs2b ⟨2026, 8, 1⟩ ⟨true, true, .ja, true, false⟩ = some .nein ∧
    andererNotar79Abs2b ⟨2026, 8, 1⟩ ⟨true, true, .ja, true, true⟩ = some .ja := by
  decide

end AustrianLawLean.NO.Beurkundung
