import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TSchischG.Lehrkraefte

/-!
# Tiroler Schischulgesetz 1995: Zulassung zu den Ausbildungslehrgängen und zur Unternehmerprüfung (§§ 17 bis 33, § 35)

Fassung: RIS, Landesrecht Tirol, geltende Fassung vom 28. Dezember 2026, Gesetz LGBl. Nr. 15/1995 (Gesetzesnummer 10000183).
Dokumentnummern: § 17 `LTI40029393`, § 19 `LTI40029395`, § 21 `LTI40029397`, § 23 `LTI40029399`, § 25 `LTI40029401`, § 27 `LTI40029403`,
§ 29 `LTI40029405`, § 31 `LTI40029407`, § 32a `LTI40029409`, § 33 `LTI40029411`, § 35 `LTI40044650`.

* **§ 17 Abs 4 TSchischG:** „Zu einem Ausbildungslehrgang nach Abs. 1 dürfen nur Personen zugelassen werden, die die allgemeine Schulpflicht
  beendet haben und die entsprechende körperliche Eignung besitzen.“ Ebenso § 25 Abs 4 und § 29 Abs 4.
* **§ 19 Abs 4 Satz 1 bis 3 TSchischG:** „Zu einem Ausbildungslehrgang nach Abs. 1 dürfen nur Personen zugelassen werden, die die entsprechende
  körperliche Eignung besitzen, die Schilehrer-Anwärterprüfung erfolgreich abgelegt haben und über jene Fertigkeiten im Schilaufen verfügen,
  die die erfolgreiche Ablegung der Landesschilehrerprüfung nach der Teilnahme am Ausbildungslehrgang erwarten lassen. Die körperliche
  Eignung ist durch ein ärztliches Zeugnis nachzuweisen. Die betreffenden Fertigkeiten sind durch die Ablegung der Eignungsprüfung
  nachzuweisen.“ Ebenso § 27 Abs 4 (nach der Snowboardlehrer-Anwärterprüfung) und § 31 Abs 4 (nach der Langlauflehrer-Anwärterprüfung).
* **§ 21 Abs 4 Satz 1 TSchischG:** „Zu einem Ausbildungslehrgang nach Abs. 1 dürfen nur Personen zugelassen werden, die die
  Landesschilehrerprüfung oder, wenn die Diplomschilehrerprüfung im Bereich Snowboard abgelegt werden soll, die Snowboardlehrerprüfung
  erfolgreich abgelegt haben und über jene Fertigkeiten in der jeweiligen Art des Schilaufens verfügen, die die erfolgreiche Ablegung der
  Diplomschilehrerprüfung nach der Teilnahme am Ausbildungslehrgang erwarten lassen.“
* **§ 23 Abs 4 Satz 1 TSchischG:** „Zu einem Ausbildungslehrgang nach Abs. 1 dürfen nur Personen zugelassen werden, die die
  Diplomschilehrerprüfung, und zwar für den Fall, dass die Schiführerprüfung im Bereich Snowboard abgelegt werden soll, im Bereich Snowboard,
  erfolgreich abgelegt haben und über jene für Schitouren erforderlichen Fertigkeiten verfügen, die die erfolgreiche Ablegung der
  Schiführerprüfung nach der Teilnahme am Ausbildungslehrgang erwarten lassen.“
* **§ 32a Abs 4 Satz 1 TSchischG:** „Zu einem Ausbildungslehrgang nach Abs. 1 dürfen nur Personen zugelassen werden, die die
  Langlauflehrerprüfung erfolgreich abgelegt haben und über jene Fertigkeiten im Langlaufen verfügen, die die erfolgreiche Ablegung der
  Diplomlanglauflehrerprüfung nach der Teilnahme am Ausbildungslehrgang erwarten lassen.“
* **§ 33 Abs 3 TSchischG:** „Zu einem Ausbildungslehrgang nach Abs. 1 dürfen nur Personen zugelassen werden, die abgesehen von der
  Unternehmerprüfung die fachliche Befähigung für die Erteilung einer Schischulbewilligung oder Spartenschischulbewilligung nach § 5 Abs. 6,
  6a oder 6b oder nach einer Verordnung nach § 5 Abs. 6c besitzen.“
* **§ 33 Abs 4 TSchischG:** „Zur Unternehmerprüfung dürfen nur Personen zugelassen werden, die an einem Ausbildungslehrgang nach Abs. 1
  teilgenommen haben.“
* **§ 35 Abs 1 TSchischG:** „Erfüllt eine Person die Voraussetzungen für die Zulassung zu einem Ausbildungslehrgang nach § 17 Abs. 1, § 19
  Abs. 1, § 21 Abs. 1, § 23 Abs. 1, § 25 Abs. 1, § 27 Abs. 1, § 29 Abs. 1, § 31 Abs. 1, § 32a Abs. 1 oder § 33 Abs. 1 nicht, so hat der
  Präsident des Tiroler Schilehrerverbandes im übertragenen Wirkungsbereich mit schriftlichem Bescheid die Zulassung abzulehnen.“
* **§ 35 Abs 2 TSchischG:** „Erfüllt eine Person die Voraussetzungen für die Zulassung zu einer Prüfung nach § 18, § 20, § 22, § 24, § 26,
  § 28, § 30, § 32, § 32b, § 33 oder zu einer Ergänzungsprüfung nach dem Tiroler EU-Berufsangelegenheiten-Gesetz nicht, so hat der
  Vorsitzende der betreffenden Prüfungskommission mit schriftlichem Bescheid die Zulassung abzulehnen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz trat nach § 59 Abs 1 mit dem Ablauf des Kundmachungstages in Kraft; die erste Fassung im RIS gilt ab 3. Februar 1995. Bis
30. September 2010 verlangten § 21 Abs 4 (RIS `LTI40044407`) nur die Landesschilehrerprüfung, § 23 Abs 4 (`LTI40044409`) die
Diplomschilehrerprüfung ohne Bereich und § 33 Abs 3 (`LTI40044411`) die Diplomschilehrerprüfung. Vor dem 1. Oktober 2010 antwortet das Modell
für diese drei Lehrgänge mit `offen` (ältere Fassungen nicht modelliert); vor dem 3. Februar 1995 bei allen.
`folge` (§ 35, gelesene Fassung ab 30. Juli 2020, `LTI40044650`) kennt keinen Stichtag und gibt nur diese Fassung wieder. Ob anerkannte
(§ 37) oder gleichgehaltene (§ 58 Abs 2) Prüfungen als „bestanden“ in den `Nachweise`n zählen, prüft dieses Modul nicht: Der Aufrufer
setzt das Feld.

## Rechtsprechung

Abfragen im RIS am 28. Dezember 2026 im Normfeld ‚SchischulG Tir 1995‘ bei VwGH, VfGH, LVwG und Justiz: zu §§ 17, 19, 21, 23, 33, 34 und
35 keine Treffer.

## Befunde

* **Ein Lehrgang hat eine andere Schwelle als die Prüfung (`anwaerterlehrgang_vor_dem_sechzehnten`):** Für den Anwärterlehrgang verlangt § 17 Abs 4
  kein Alter, nur das Ende der Schulpflicht und die körperliche Eignung; die Anwärterprüfung verlangt nach § 18 Abs 1 das vollendete
  16. Lebensjahr. Wer 15 ist, die Schulpflicht beendet hat und geeignet ist, darf den Lehrgang besuchen, zur Prüfung aber noch nicht.
* **Die Diplomlehrgänge verlangen keine körperliche Eignung (`diplom_ohne_eignung`):** §§ 21, 23 und 32a nennen weder die Eignung noch ein
  ärztliches Zeugnis, nur die frühere Prüfung und die Eignungsprüfung (Fertigkeiten).
* **Snowboard läuft über die Snowboardlehrerprüfung (`diplom_snowboard_braucht_snowboardlehrer`):** Wer den Diplomlehrgang im Bereich Snowboard
  besuchen will, braucht die Snowboardlehrerprüfung; die Landesschilehrerprüfung genügt nicht.
* **Die Nachsicht nach § 39 öffnet nur Prüfungen:** § 39 nennt Prüfungen nach §§ 18 bis 33, keinen Lehrgang.

## Nicht modelliert

* Lehrstoff und Dauer der Lehrgänge (Verordnung der Landesregierung, Katalog der Gegenstände); die Eignungsprüfung selbst (§ 19 Abs 5 und
  die Verweise darauf).
* Ob die „entsprechende“ körperliche Eignung vorliegt, wenn das Gesetz kein Zeugnis verlangt (§§ 17, 25, 29): Wertung.
* Die fachliche Befähigung nach § 5 Abs 6 bis 6c (`Bewilligung.befaehigt`, `Sparte.befaehigt`): Eingabe `befaehigtOhneUnternehmer`.
* § 23 Abs 4, alpiner Schiführerlehrgang: Ob „die Diplomschilehrerprüfung“ ohne Bereich auch die im Bereich Snowboard meint, ist offen (dafür
  der Wortlaut und § 22 Abs 1, dagegen die gesonderte Nennung im selben Satz; Rechtsprechung nicht gefunden). Wer nur diese hat, erhält `offen`,
  wie bei den Prüfern in `TSchischG.Kommission`.
* Ergänzungsprüfungen nach dem Tiroler EU-Berufsangelegenheiten-Gesetz.

* @nicht-modelliert 10000183/p17/abs1: Auftrag an den Verband, Lehrgänge nach Bedarf durchzuführen.
* @nicht-modelliert 10000183/p17/abs2: Verordnungsermächtigung (Lehrstoff und Dauer).
* @nicht-modelliert 10000183/p17/abs3: Gegenstände des Lehrgangs, Katalog.
* @nicht-modelliert 10000183/p25/abs1: Auftrag an den Verband, Lehrgänge nach Bedarf durchzuführen.
* @nicht-modelliert 10000183/p25/abs2: Verordnungsermächtigung (Lehrstoff und Dauer).
* @nicht-modelliert 10000183/p25/abs3: Gegenstände des Lehrgangs, Katalog.
* @nicht-modelliert 10000183/p29/abs1: Auftrag an den Verband, Lehrgänge nach Bedarf durchzuführen.
* @nicht-modelliert 10000183/p29/abs2: Verordnungsermächtigung (Lehrstoff und Dauer).
* @nicht-modelliert 10000183/p29/abs3: Gegenstände des Lehrgangs, Katalog.
* @nicht-modelliert 10000183/p19/abs1: Auftrag an den Verband, Lehrgänge nach Bedarf durchzuführen.
* @nicht-modelliert 10000183/p19/abs2: Verordnungsermächtigung (Lehrstoff und Dauer).
* @nicht-modelliert 10000183/p19/abs3: Gegenstände des Lehrgangs, Katalog.
* @nicht-modelliert 10000183/p19/abs5: Verordnung zur Eignungsprüfung.
* @nicht-modelliert 10000183/p21/abs1: Auftrag an den Verband, Lehrgänge nach Bedarf durchzuführen.
* @nicht-modelliert 10000183/p21/abs2: Verordnungsermächtigung (Lehrstoff und Dauer).
* @nicht-modelliert 10000183/p21/abs3: Gegenstände des Lehrgangs, Katalog.
* @nicht-modelliert 10000183/p21/abs5: Verordnung zur Eignungsprüfung.
* @nicht-modelliert 10000183/p23/abs1: Auftrag an den Verband, Lehrgänge nach Bedarf durchzuführen.
* @nicht-modelliert 10000183/p23/abs2: Verordnungsermächtigung (Lehrstoff und Dauer).
* @nicht-modelliert 10000183/p23/abs3: Gegenstände des Lehrgangs, Katalog.
* @nicht-modelliert 10000183/p23/abs5: Verordnung zur Eignungsprüfung.
* @nicht-modelliert 10000183/p27/abs1: Auftrag an den Verband, Lehrgänge nach Bedarf durchzuführen.
* @nicht-modelliert 10000183/p27/abs2: Verordnungsermächtigung (Lehrstoff und Dauer).
* @nicht-modelliert 10000183/p27/abs3: Gegenstände des Lehrgangs, Katalog.
* @nicht-modelliert 10000183/p27/abs5: Verordnung zur Eignungsprüfung.
* @nicht-modelliert 10000183/p31/abs1: Auftrag an den Verband, Lehrgänge nach Bedarf durchzuführen.
* @nicht-modelliert 10000183/p31/abs2: Verordnungsermächtigung (Lehrstoff und Dauer).
* @nicht-modelliert 10000183/p31/abs3: Gegenstände des Lehrgangs, Katalog.
* @nicht-modelliert 10000183/p31/abs5: Verordnung zur Eignungsprüfung.
* @nicht-modelliert 10000183/p32a/abs1: Auftrag an den Verband, Lehrgänge nach Bedarf durchzuführen.
* @nicht-modelliert 10000183/p32a/abs2: Verordnungsermächtigung (Lehrstoff und Dauer).
* @nicht-modelliert 10000183/p32a/abs3: Gegenstände des Lehrgangs, Katalog.
* @nicht-modelliert 10000183/p32a/abs5: Verordnung zur Eignungsprüfung.
* @nicht-modelliert 10000183/p33/abs1: Auftrag an den Verband zur Vorbereitung.
* @nicht-modelliert 10000183/p33/abs2: Verordnung und Gegenstände, Katalog.
* @nicht-modelliert 10000183/p33/abs5: Verordnung zur Unternehmerprüfung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17 bis 33, § 35 Tiroler Schischulgesetz 1995 | `anwaerterlehrgang_vor_dem_sechzehnten`, `diplom_snowboard_braucht_snowboardlehrer`, `landeslehrgang_braucht_anwaerterpruefung`, `ablehnung_nur_bei_nein`

namespace AustrianLawLean.TSchischG.Lehrgaenge

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- §§ 21, 23: der Bereich der Prüfung. -/
inductive Bereich where
  | alpin
  | snowboard
  deriving DecidableEq, Repr

/-- § 35 Abs 1: die Ausbildungslehrgänge, §§ 17 bis 33. -/
inductive Lehrgang where
  /-- § 17. -/
  | schilehrerAnwaerter
  /-- § 19. -/
  | landesschilehrer
  /-- § 21. -/
  | diplomschilehrer (b : Bereich)
  /-- § 23. -/
  | schifuehrer (b : Bereich)
  /-- § 25. -/
  | snowboardlehrerAnwaerter
  /-- § 27. -/
  | snowboardlehrer
  /-- § 29. -/
  | langlauflehrerAnwaerter
  /-- § 31. -/
  | langlauflehrer
  /-- § 32a. -/
  | diplomlanglauflehrer
  /-- § 33 Abs 1. -/
  | unternehmer
  deriving DecidableEq, Repr

/-- Was eine Person, die einen Lehrgang besuchen will, mitbringt. Alle Felder sind Pflichtfelder. -/
structure Nachweise where
  /-- Die allgemeine Schulpflicht ist beendet (§§ 17, 25, 29). -/
  schulpflichtBeendet : Bool
  /-- Die körperliche Eignung liegt vor (§§ 17, 25, 29; Wertung). -/
  eignung : Wertung
  /-- Ein ärztliches Zeugnis über die körperliche Eignung liegt vor (§§ 19, 27, 31). -/
  zeugnis : Bool
  /-- Schilehrer-Anwärterprüfung bestanden. -/
  anwaerterpruefung : Bool
  /-- Landesschilehrerprüfung bestanden. -/
  landesschilehrerpruefung : Bool
  /-- Diplomschilehrerprüfung im alpinen Bereich bestanden. -/
  diplomAlpin : Bool
  /-- Diplomschilehrerprüfung im Bereich Snowboard bestanden. -/
  diplomSnowboard : Bool
  /-- Snowboardlehrer-Anwärterprüfung bestanden. -/
  snowboardAnwaerterpruefung : Bool
  /-- Snowboardlehrerprüfung bestanden. -/
  snowboardlehrerpruefung : Bool
  /-- Langlauflehrer-Anwärterprüfung bestanden. -/
  langlaufAnwaerterpruefung : Bool
  /-- Langlauflehrerprüfung bestanden. -/
  langlauflehrerpruefung : Bool
  /-- Die für den gewählten Lehrgang vorgesehene Eignungsprüfung (Fertigkeiten) ist bestanden. -/
  eignungspruefung : Bool
  /-- § 33 Abs 3: die fachliche Befähigung nach § 5 Abs 6, 6a, 6b oder 6c liegt abgesehen von der Unternehmerprüfung vor. -/
  befaehigtOhneUnternehmer : Bool
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des Wortlauts (geltende Fassung), ohne Zeitbezug.

    **Lesart:** § 17 Abs 4 und § 33 Abs 4 sagen nur, wer zugelassen werden darf; dass bei erfüllten
    Voraussetzungen zuzulassen ist, folgt das Modell aus § 35, der nur das Fehlen als Ablehnungsgrund nennt.

    @key 10000183/p17/abs4
    @key 10000183/p19/abs4/satz1-3
    @key 10000183/p21/abs4/satz1-2
    @key 10000183/p23/abs4/satz1-2
    @key 10000183/p25/abs4
    @key 10000183/p27/abs4/satz1-3
    @key 10000183/p29/abs4
    @key 10000183/p31/abs4/satz1-3
    @key 10000183/p32a/abs4/satz1-2
    @key 10000183/p33/abs3 -/
def erfuellt (l : Lehrgang) (n : Nachweise) : Wertung :=
  match l with
  | .schilehrerAnwaerter | .snowboardlehrerAnwaerter | .langlauflehrerAnwaerter =>
    Wertung.und (Wertung.ofBool n.schulpflichtBeendet) n.eignung
  | .landesschilehrer => Wertung.ofBool (n.zeugnis && n.anwaerterpruefung && n.eignungspruefung)
  | .snowboardlehrer => Wertung.ofBool (n.zeugnis && n.snowboardAnwaerterpruefung && n.eignungspruefung)
  | .langlauflehrer => Wertung.ofBool (n.zeugnis && n.langlaufAnwaerterpruefung && n.eignungspruefung)
  | .diplomschilehrer .alpin => Wertung.ofBool (n.landesschilehrerpruefung && n.eignungspruefung)
  | .diplomschilehrer .snowboard => Wertung.ofBool (n.snowboardlehrerpruefung && n.eignungspruefung)
  | .schifuehrer .alpin =>
    Wertung.und (if n.diplomAlpin then .ja else if n.diplomSnowboard then .offen else .nein) (Wertung.ofBool n.eignungspruefung)
  | .schifuehrer .snowboard => Wertung.ofBool (n.diplomSnowboard && n.eignungspruefung)
  | .diplomlanglauflehrer => Wertung.ofBool (n.langlauflehrerpruefung && n.eignungspruefung)
  | .unternehmer => Wertung.ofBool n.befaehigtOhneUnternehmer

/-- Erste Fassung im RIS: 3. Februar 1995. -/
def inKraft : Datum := ⟨1995, 2, 3⟩

/-- Beginn der geltenden Fassung von §§ 21, 23 und 33. -/
def fassung2010 : Datum := ⟨2010, 10, 1⟩

/-- Für diese Lehrgänge lautete das Gesetz vor dem 1. Oktober 2010 anders. -/
def altAnders : Lehrgang → Bool
  | .diplomschilehrer _ | .schifuehrer _ | .unternehmer => true
  | _ => false

/-- Zulassung zum Lehrgang am `stichtag`: nach `erfuellt`, vor dem Geltungsbeginn der gelesenen Fassung `offen`. **Lesart:** § 17 Abs 4 und § 33 Abs 4 sagen nur, wer zugelassen werden darf; dass bei erfüllten
    Voraussetzungen zuzulassen ist, folgt das Modell aus § 35, der nur das Fehlen als Ablehnungsgrund nennt. -/
def zulassung (l : Lehrgang) (n : Nachweise) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag inKraft || (altAnders l && Datum.lt stichtag fassung2010) then .offen else erfuellt l n

/-- § 33 Abs 4: Zur Unternehmerprüfung darf, wer an dem Lehrgang teilgenommen hat; § 39 erlaubt die Nachsicht von der Teilnahme
    (`nachsicht` als Tatsache der erteilten Nachsicht).

    **Lesart:** § 17 Abs 4 und § 33 Abs 4 sagen nur, wer zugelassen werden darf; dass bei erfüllten
    Voraussetzungen zuzulassen ist, folgt das Modell aus § 35, der nur das Fehlen als Ablehnungsgrund nennt.

    @key 10000183/p33/abs4 -/
def unternehmerpruefungZulaessig (teilgenommen nachsicht : Bool) : Bool := teilgenommen || nachsicht

/-- § 35: die Stelle, die die Zulassung ablehnt. -/
inductive Stelle where
  /-- Abs 1: Präsident des Tiroler Schilehrerverbandes (Lehrgänge). -/
  | praesident
  /-- Abs 2: Vorsitzender der Prüfungskommission (Prüfungen). -/
  | vorsitzender
  deriving DecidableEq, Repr

/-- § 35: Wofür die Zulassung beantragt ist. -/
inductive Art where
  | lehrgang
  | pruefung
  deriving DecidableEq, Repr

/-- § 35: Was folgt aus dem Ergebnis der Zulassungsprüfung. -/
inductive Folge where
  | ablehnungMitBescheid (stelle : Stelle)
  /-- Die Voraussetzungen sind erfüllt; § 35 ordnet keine Ablehnung an. -/
  | keineAblehnung
  | offen
  deriving DecidableEq, Repr

/-- § 35 Abs 1 und 2: Sind die Voraussetzungen nicht erfüllt, ist die Zulassung mit schriftlichem Bescheid abzulehnen.

    @key 10000183/p35/abs1
    @key 10000183/p35/abs2 -/
def folge (art : Art) : Wertung → Folge
  | .nein => .ablehnungMitBescheid (match art with | .lehrgang => .praesident | .pruefung => .vorsitzender)
  | .ja => .keineAblehnung
  | .offen => .offen

/-- **Satz (§ 35):** Abgelehnt wird genau dann, wenn die Voraussetzungen feststehend fehlen. -/
theorem ablehnung_nur_bei_nein (art : Art) (w : Wertung) :
    (∃ s, folge art w = .ablehnungMitBescheid s) ↔ w = .nein := by
  cases w <;> cases art <;> simp [folge]

/-- **Satz (§ 35 Abs 1 und 2):** Über Lehrgänge entscheidet der Präsident, über Prüfungen der Kommissionsvorsitzende. -/
theorem wer_lehnt_ab :
    folge .lehrgang .nein = .ablehnungMitBescheid .praesident ∧ folge .pruefung .nein = .ablehnungMitBescheid .vorsitzender := by decide

/-- Eine Musterperson, die nichts mitbringt außer dem, was die Beispiele setzen. -/
def muster : Nachweise :=
  { schulpflichtBeendet := true, eignung := .ja, zeugnis := false, anwaerterpruefung := false, landesschilehrerpruefung := false,
    diplomAlpin := false, diplomSnowboard := false, snowboardAnwaerterpruefung := false, snowboardlehrerpruefung := false,
    langlaufAnwaerterpruefung := false, langlauflehrerpruefung := false, eignungspruefung := false, befaehigtOhneUnternehmer := false }

/-- **Satz (§ 17 Abs 4 gegen § 18 Abs 1):** Wer am 12. März 2011 geboren ist, die Schulpflicht beendet hat und geeignet ist, darf am
    15. Geburtstag den Anwärterlehrgang besuchen, ist zur Anwärterprüfung aber auch mit dem Lehrgang noch nicht zugelassen. -/
theorem anwaerterlehrgang_vor_dem_sechzehnten :
    zulassung .schilehrerAnwaerter muster ⟨2026, 3, 12⟩ = .ja ∧
    Lehrkraefte.zugelassen .schilehrerAnwaerter ⟨⟨2011, 3, 12⟩, true, false, .wochen 0⟩ ⟨2026, 3, 12⟩ = .nein := by decide

/-- **Satz (§ 19 Abs 4):** Der Lehrgang zur Landesschilehrerprüfung setzt Zeugnis, Anwärterprüfung und Eignungsprüfung voraus. -/
theorem landeslehrgang_braucht_anwaerterpruefung (n : Nachweise) (h : erfuellt .landesschilehrer n = .ja) :
    n.zeugnis = true ∧ n.anwaerterpruefung = true ∧ n.eignungspruefung = true := by
  cases hz : n.zeugnis <;> cases ha : n.anwaerterpruefung <;> cases he : n.eignungspruefung <;>
    simp [erfuellt, Wertung.ofBool, hz, ha, he] at h ⊢

/-- **Satz (§ 21 Abs 4):** Für den Diplomlehrgang im Bereich Snowboard braucht es die Snowboardlehrerprüfung; die
    Landesschilehrerprüfung ersetzt sie nicht. -/
theorem diplom_snowboard_braucht_snowboardlehrer (n : Nachweise) (h : n.snowboardlehrerpruefung = false) :
    erfuellt (.diplomschilehrer .snowboard) n = .nein := by
  simp [erfuellt, Wertung.ofBool, h]

/-- **Satz (§§ 21, 23, 32a):** Die Diplom- und Führerlehrgänge hängen nicht von Schulpflicht, Eignung oder Zeugnis ab. Ausgewiesen: entfaltet die Definition. -/
theorem diplom_ohne_eignung (b : Bereich) (n : Nachweise) (s z : Bool) (e : Wertung) :
    erfuellt (.diplomschilehrer b) { n with schulpflichtBeendet := s, eignung := e, zeugnis := z } = erfuellt (.diplomschilehrer b) n ∧
    erfuellt (.schifuehrer b) { n with schulpflichtBeendet := s, eignung := e, zeugnis := z } = erfuellt (.schifuehrer b) n ∧
    erfuellt .diplomlanglauflehrer { n with schulpflichtBeendet := s, eignung := e, zeugnis := z } = erfuellt .diplomlanglauflehrer n := by
  cases b <;> exact ⟨rfl, rfl, rfl⟩

/-- **Satz (§§ 17, 25, 29):** Offene Eignung bleibt offen, fehlendes Ende der Schulpflicht schlägt sie. -/
theorem anwaerterlehrgang_eignung_offen (n : Nachweise) (h : n.eignung = .offen) :
    erfuellt .schilehrerAnwaerter n = (if n.schulpflichtBeendet then .offen else .nein) := by
  cases hs : n.schulpflichtBeendet <;> simp [erfuellt, Wertung.ofBool, Wertung.und, h, hs]

/-- **Satz (§ 23 Abs 4, Snowboard):** Ohne Diplomschilehrerprüfung im Bereich Snowboard kein Schiführerlehrgang im Bereich Snowboard. -/
theorem schifuehrer_snowboard_braucht_diplom_snowboard (n : Nachweise) (h : n.diplomSnowboard = false) :
    erfuellt (.schifuehrer .snowboard) n = .nein := by
  simp [erfuellt, Wertung.ofBool, h]

/-- Beispiele: jede Kette beidseitig. -/
theorem lehrgang_beispiele :
    erfuellt .landesschilehrer { muster with zeugnis := true, anwaerterpruefung := true, eignungspruefung := true } = .ja ∧
    erfuellt .snowboardlehrer { muster with zeugnis := true, snowboardAnwaerterpruefung := true, eignungspruefung := true } = .ja ∧
    erfuellt .snowboardlehrer { muster with zeugnis := true, anwaerterpruefung := true, eignungspruefung := true } = .nein ∧
    erfuellt .langlauflehrer { muster with zeugnis := true, langlaufAnwaerterpruefung := true, eignungspruefung := true } = .ja ∧
    erfuellt .langlauflehrer { muster with langlaufAnwaerterpruefung := true, eignungspruefung := true } = .nein ∧
    erfuellt (.diplomschilehrer .alpin) { muster with landesschilehrerpruefung := true, eignungspruefung := true } = .ja ∧
    erfuellt (.diplomschilehrer .snowboard) { muster with landesschilehrerpruefung := true, eignungspruefung := true } = .nein ∧
    erfuellt (.schifuehrer .alpin) { muster with diplomSnowboard := true, eignungspruefung := true } = .offen ∧
    erfuellt (.schifuehrer .alpin) { muster with diplomAlpin := true, eignungspruefung := true } = .ja ∧
    erfuellt (.schifuehrer .snowboard) { muster with diplomAlpin := true, eignungspruefung := true } = .nein ∧
    erfuellt .diplomlanglauflehrer { muster with langlauflehrerpruefung := true, eignungspruefung := true } = .ja ∧
    erfuellt .unternehmer muster = .nein ∧ erfuellt .unternehmer { muster with befaehigtOhneUnternehmer := true } = .ja ∧
    erfuellt .snowboardlehrerAnwaerter { muster with eignung := .offen } = .offen := by decide

/-- **Satz (Geltungsbeginn):** Am 30. September 2010 ist die Frage nach dem Diplomlehrgang offen, am 1. Oktober 2010 entscheidet der
    Wortlaut; vor dem 3. Februar 1995 ist jede Frage offen. -/
theorem geltungsbeginn_grenze :
    zulassung (.diplomschilehrer .alpin) muster ⟨2010, 9, 30⟩ = .offen ∧ zulassung (.diplomschilehrer .alpin) muster ⟨2010, 10, 1⟩ = .nein ∧
    zulassung .schilehrerAnwaerter muster ⟨1995, 2, 2⟩ = .offen ∧ zulassung .schilehrerAnwaerter muster ⟨1995, 2, 3⟩ = .ja ∧
    zulassung .unternehmer muster ⟨2009, 1, 1⟩ = .offen ∧ zulassung (.schifuehrer .alpin) muster ⟨2009, 1, 1⟩ = .offen := by decide

/-- Beispiele (§ 33 Abs 4 mit § 39): Teilnahme oder Nachsicht genügt, ohne beides nicht. -/
theorem unternehmerpruefung_beispiele :
    unternehmerpruefungZulaessig true false = true ∧ unternehmerpruefungZulaessig false true = true ∧
    unternehmerpruefungZulaessig false false = false := by decide

end AustrianLawLean.TSchischG.Lehrgaenge
