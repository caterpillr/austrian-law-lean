import AustrianLawLean.OoeAufzG.Pruefung

/-!
# Oberösterreich: Benützung, Mängel, Betriebseinstellung, Sperre, Betriebskontrolle und Strafe bei Aufzügen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Oberösterreichisches Landesrecht, Fassung vom 25. Dezember 2026, CC BY 4.0. „Oö. Aufzugsgesetz 1998“
(Gesetzesnummer 10000612): § 7 (`LOO40023729`, ab 1. Jänner 2023), §§ 8, 10, 14 (`LOO12009080`, `LOO12009082`, `LOO12009086`,
ab 1. Jänner 1999), § 15 (`LOO40009924`, ab 29. Dezember 2009). „Oö. Aufzugsverordnung 2010“ (Gesetzesnummer 20000603): § 6
(`LOO40010366`, ab 27. März 2010), §§ 8, 9, 10 (`LOO40017821`, `LOO40017822`, `LOO40017823`, ab 1. Juli 2017), § 11
(`LOO40010371`).

Zitate (wörtlich):
* **§ 7 Abs 1:** „Wird innerhalb einer Frist von acht Wochen ab Einlangen der vollständigen und ordnungsgemäß belegten Anzeige die
  Benützung (Inbetriebnahme) nicht untersagt oder stellt die Behörde schon vor Ablauf dieser Frist fest, daß Untersagungsgründe
  nicht gegeben sind, darf der Aufzug benützt und in Betrieb genommen werden.“
* **§ 7 Abs 4:** „Der Aufzug darf bis zur allfälligen Versagung der Benützungsbewilligung oder Erlassung eines
  Untersagungsbescheides provisorisch benützt werden, wenn ein mängelfreier Abnahmebefund vorliegt.“
* **§ 8 Abs 5:** „Werden Mängel oder Gebrechen innerhalb der Frist (Abs. 4) nicht behoben, hat der Aufzugsprüfer dies der Behörde
  unverzüglich anzuzeigen.“
* **§ 10 Abs 1:** „Solche Aufzüge dürfen erst nach Behebung der Mängel oder Gebrechen nach erfolgter Abnahmeprüfung (§ 7 Abs. 3) durch
  den Aufzugsprüfer wieder betrieben werden.“
* **§ 10 Abs 4:** „Aufzüge, die von der Behörde gesperrt wurden, dürfen nur mit ihrer Bewilligung, der eine Abnahmeprüfung
  (§ 7 Abs. 3) vorauszugehen hat, wieder benützt werden.“
* **§ 15 Abs 2:** „mit Geldstrafen bis zu 22.000 Euro zu bestrafen“.
* **§ 9 Abs 3 der Verordnung:** „sind die Betriebskontrollen viermal jährlich durchzuführen, wobei der Zeitabstand zwischen zwei
  Betriebskontrollen vier Monate nicht überschreiten darf“.

## Annahmen und Lesarten

1. **§ 9 Abs 2 und 3 der Verordnung zugleich.** Erfüllt eine Anlage die Voraussetzungen beider Absätze, geht Abs 3 (viermal
   jährlich) als der speziellere vor, sonst bliebe er neben Abs 2 leer. *Lesart*; `abs3_vor_abs2` zeigt den Unterschied.
2. **§ 9 Abs 2.** Die Verknüpfung wird gelesen als: Fehlschließsicherung an der Schachttürverriegelung **und** gesicherte
   Lastträgeröffnungen **und** (durchgehende Umwehrung **oder** Lastträgertürverriegelungen mit Fehlschließsicherung).
3. **Ende der acht Wochen und der Mängelfrist an freien Tagen:** offen (der Text ordnet nichts an).
4. **§ 7 Abs 4 neben Abs 1.** Mit mängelfreiem Abnahmebefund darf schon vor Ablauf der acht Wochen provisorisch benützt werden.
5. **Vorverlegung des Stichtags** (§ 6 Abs 1 letzter Satz der Verordnung): ‚höchstens sechs Monate‘ wird kalendarisch gerechnet
   (`Datum.plusMonate`).
6. **Stichtag.** Gerechnet wird erst ab der jeweils gelesenen Fassung, davor `none` oder `offen`.

7. **Anwendungsbereich.** Die Anlage fällt unter § 1 des Gesetzes (nicht in Betriebsstätten nach Gewerbe-,
   Verkehrs-Arbeitsinspektions- oder Bergrecht, kein Treppenschrägaufzug bis 0,15 m/s im Kleinhaus); für Fahrtreppen und
   Fahrsteige gelten die §§ 3 bis 16 sinngemäß (§ 17).

## Geltungsbeginn

§ 7 gilt in der gelesenen Fassung ab 1. Jänner 2023 (LGBl. Nr. 111/2022), § 15 ab 29. Dezember 2009 (LGBl. Nr. 91/2009), die
Regeln der Verordnung zur Betriebskontrolle ab 1. Juli 2017 (LGBl. Nr. 45/2017). § 16 Abs 1 des Gesetzes lässt ältere Bewilligungen
und Anzeigen gelten (nachträgliche Vorschreibungen nur zur Gefahrenabwehr); § 16 Abs 3 und Art. II betreffen Prüfer, Wärter und
die Novelle 2009. Diese Übergänge ändern die hier modellierten Regeln nicht; für vor 1999 errichtete Aufzüge richtet sich nach § 16 Abs 1,
was vorschriftsgemäß ist (Eingabe `nichtVorschriftsgemaess`), nach ihrer Bewilligung oder Anzeige. §§ 8, 10 und 14 stehen seit dem 1. Jänner 1999
unverändert; die Funktionen dazu haben keinen Stichtag und gelten nicht für die Zeit davor. Die Werte der §§ 8 und 9 der
Verordnung (Alter 18, 30 Minuten) stimmen mit der Fassung von 2010 überein.

## Rechtsprechung

Abfragen im RIS nach der Norm „AufzugsG OÖ 1998“ (Lvwg und Vwgh, dort nur Rechtssätze) und mit Suchworten zu Aufzug, Sperre,
Mängeln und Aufzugsprüfer (Entscheidungstexte): keine Entscheidung zu §§ 7, 10 oder 15 gefunden.

## Befunde

* Nach einer Betriebseinstellung verlangt § 10 Abs 1 Oö. Aufzugsgesetz eine neue Abnahmeprüfung durch den Aufzugsprüfer;
  in Wien verlangt § 13 Abs 1 eine neuerliche Betriebskontrolle, daneben regelt § 13 Abs 4 eine Überprüfung vor der
  Wiederinbetriebnahme.
* Die Sperre nach § 10 Abs 4 kennt kein Ermessen und kein Absehen wie § 13 Abs 3a in Wien.

## Nicht modelliert

* § 4 bis § 6 (Anzeige der Errichtung, wesentliche Änderung, Untersagung, Unterlagen), § 7 Abs 2 und 3 (Bauordnung, Abnahmebefund).
* § 8 Abs 3 (Befund, Hilfskräfte, Anwesenheit), § 9 (außerordentliche Überprüfung), § 10 Abs 2 und 3 (Aufzugsbuch, Unfälle).
* § 11 bis § 13 (Aufzugsbuch, Betreuung, Aufzugsprüfer), § 16 bis § 19.
* § 9 Abs 1, 6 und 8 der Verordnung (Umfang der Kontrolle nach der Hebeanlagen-Betriebsverordnung, Meldung von Mängeln).
* Verjährung nach § 31 VStG und Tilgung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 7, 8, 10, 14, 15 Oö. Aufzugsgesetz 1998, §§ 6, 8 bis 11 Oö. Aufzugsverordnung 2010 (Benützung, Mängel, Sperre, Kontrolle, Strafe) | `untersagt_in_der_frist`, `sperre_bei_jedem_grund`, `vier_monate_nur_mit_abs3`

namespace AustrianLawLean.OoeAufzG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Benützung (§ 7) -/

/-- Ausgang der Frage, ob ein neu errichteter oder wesentlich geänderter Aufzug benützt werden darf. -/
inductive Benuetzung where
  /-- Untersagungsbescheid oder Versagung. -/
  | untersagt
  /-- Nach § 7 Abs 1 benützbar (Fristablauf oder Feststellung). -/
  | erlaubt
  /-- Nach § 7 Abs 4 provisorisch benützbar (mängelfreier Abnahmebefund). -/
  | provisorisch
  | nichtZulaessig
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 4 am Tag `tag`. `anzeige`: Einlangen der vollständigen und ordnungsgemäß belegten Anzeige. `untersagtAm`: Tag
    der Untersagung oder Versagung. Eine Untersagung nach Ablauf der acht Wochen regelt Abs 1 nicht (`offen`). `mitGebaeude`:
    mit dem Gebäude nach § 4 Abs 4 oder § 5 Abs 3 errichtet; dafür gilt nach Abs 2 die Bauordnung (`offen`, nicht modelliert).
    `none` vor der Fassung ab 1. Jänner 2023. -/
def benuetzung (anzeige tag : Datum) (mitGebaeude : Bool) (untersagtAm : Option Datum)
    (feststellungKeineGruende maengelfreierBefund : Bool) : Option Benuetzung :=
  if tag.lt ⟨2023, 1, 1⟩ then none
  else some (
    if mitGebaeude then .offen
    else match untersagtAm.filter (·.le tag) with
    | some u =>
      match rechtzeitigMitOderOhneVerschiebung (anzeige.plusTage 56) u with
      | .ja => .untersagt
      | _ => .offen
    | none =>
      if feststellungKeineGruende then .erlaubt
      else match rechtzeitigMitOderOhneVerschiebung (anzeige.plusTage 56) tag with
        | .nein => .erlaubt
        | .offen => if maengelfreierBefund then .provisorisch else .offen
        | .ja => if maengelfreierBefund then .provisorisch else .nichtZulaessig)

/-! ## Mängel (§ 8 Abs 2, 4 und 5) -/

/-- § 8 Abs 5: hat der Aufzugsprüfer der Behörde anzuzeigen? Bei einer nicht fristgerecht behobenen Mängelliste (`behoben` =
    bis zum Ende der vom Prüfer bestimmten Frist) oder bei einer nicht angezeigten wesentlichen Änderung. `offen`, wenn die Frist
    am rechnerischen Tag endet, aber dieser Tag frei ist. -/
def anzeigeAnBehoerde (behoben unangezeigteAenderung : Bool) (fristEnde heute : Datum) : Wertung :=
  if unangezeigteAenderung then .ja
  else if behoben then .nein
  else (rechtzeitigMitOderOhneVerschiebung fristEnde heute).nicht

/-- § 8 Abs 2 Satz 2: zeigt der Eigentümer keinen Prüfer an, betraut die Behörde auf seine Kosten einen. -/
def behoerdeBetrautPruefer (prueferAngezeigt : Bool) : Bool := !prueferAngezeigt

/-! ## Betriebseinstellung und Sperre (§ 10) -/

/-- § 10 Abs 1 Satz 1: sofort einzustellen ist der Betrieb, wenn der Aufzug nicht betriebssicher scheint oder vom Prüfer als nicht
    betriebssicher bezeichnet wird. -/
def betriebEinzustellen (scheintUnsicher prueferUnsicher : Bool) : Bool := scheintUnsicher || prueferUnsicher

/-- § 10 Abs 1 Satz 2: wieder betrieben werden darf erst nach Behebung **und** erfolgter Abnahmeprüfung. `true` heißt nur, dass
    diese zwei Voraussetzungen erfüllt sind. -/
def wiederbetreibbar (behoben abnahmepruefung : Bool) : Bool := behoben && abnahmepruefung

/-- § 10 Abs 4: die Gründe einer Sperre. -/
inductive Sperrgrund where
  /-- entspricht § 3 oder den baurechtlichen Bestimmungen nicht mehr. -/
  | nichtVorschriftsgemaess
  /-- entgegen § 8 Abs 1 nicht regelmäßig überprüft. -/
  | nichtRegelmaessigGeprueft
  /-- Fälle des § 8 Abs 5: Mängel nicht behoben oder wesentliche Änderung nicht angezeigt. -/
  | faelleAbs5
  deriving DecidableEq, Repr

/-- § 10 Abs 4 Satz 1: die Behörde **hat** zu sperren, sobald ein Grund vorliegt; ein Ermessen nennt der Text nicht. -/
def zuSperren (gruende : List Sperrgrund) : Bool := !gruende.isEmpty

/-- § 10 Abs 4 Satz 2: nur mit Bewilligung der Behörde, der eine Abnahmeprüfung vorauszugehen hat. -/
def nachSperreBenuetzbar (bewilligung abnahmepruefungVorher : Bool) : Bool := bewilligung && abnahmepruefungVorher

/-! ## Verantwortliche Person und Strafe (§§ 14, 15) -/

/-- Gegen wen sich Geldstrafen richten. -/
inductive Adressat where
  | eigentuemer
  | betrautePerson
  | taeterSelbst
  deriving DecidableEq, Repr

/-- Wer die Tat begangen hat. -/
inductive Taeter where
  | eigentuemer
  /-- Wärter oder Betreuungsunternehmen (§ 15 Abs 1 Z 5) oder sonst Verfügungsberechtigte (Z 1, 2 und 6). -/
  | andere
  deriving DecidableEq, Repr

/-- §§ 14 und 15 Abs 3: Wer selbst den Tatbestand verwirklicht und nicht Aufzugseigentümer ist, wird selbst bestraft. An die Stelle
    des Eigentümers tritt die betraute Person nur, wenn sie nachweislich zugestimmt hat, der Behörde bekannt gegeben und im
    Aufzugsbuch eingetragen ist; ihre Verantwortlichkeit endet mit der Mitteilung an die Behörde. `beendigungMitgeteilt` heißt:
    die Beendigung war der Behörde schon vor der Tat mitgeteilt. -/
def strafadressat (t : Taeter) (zugestimmt bekanntgegeben eingetragen beendigungMitgeteilt : Bool) : Adressat :=
  match t with
  | .andere => .taeterSelbst
  | .eigentuemer =>
    if zugestimmt && bekanntgegeben && eingetragen && !beendigungMitgeteilt then .betrautePerson else .eigentuemer

/-- § 15 Abs 2: Höchststrafe in Cent für jede Tat der Z 1 bis 6. `none` vor der gelesenen Fassung (29. Dezember 2009). -/
def hoechststrafeCent (tattag : Datum) : Option Nat :=
  if tattag.lt ⟨2009, 12, 29⟩ then none else some 2200000

/-! ## Wärter und Betriebskontrolle (§§ 8 bis 10 Verordnung) -/

/-- § 8 Abs 1 Sätze 1 und 2: mindestens 18 Jahre alt, geistig und körperlich geeignet, verlässlich und mit Einrichtung, Betrieb
    und den Betriebs- und Wartungsanleitungen vertraut. -/
def waerterGeeignet (alterInVollendetenJahren : Nat) (geeignet verlaesslich vertraut : Wertung) : Wertung :=
  if alterInVollendetenJahren < 18 then .nein else Wertung.und geeignet (Wertung.und verlaesslich vertraut)

/-- § 8 Abs 2: mit der Befreiung vor Ort muss längstens 30 Minuten nach dem Notruf begonnen werden können. -/
def befreiungRechtzeitig (minutenNachNotruf : Nat) : Bool := decide (minutenNachNotruf ≤ 30)

/-- Längster Abstand zwischen zwei Betriebskontrollen. -/
inductive Abstand where
  | betriebstag
  | taeglich
  | eineWoche
  | vierMonate
  deriving DecidableEq, Repr

/-- Anlagenart. `person`: Fehlschließsicherung der Schachttürverriegelung; Öffnungen mit Tür, Lichtschranke, Lichtgitter oder
    beweglicher Schwelle; durchgehende Umwehrung; Lastträgertürverriegelungen mit Fehlschließsicherung; erfüllt § 7 Abs 3 der
    Hebeanlagen-Betriebsverordnung 2009 (`abs3`). -/
inductive Anlage where
  | person (fehlschluss oeffnungen umwehrung lasttraegerFehlschluss abs3 : Bool)
  | treppenschraeg
  | gueter
  | fahrtreppeOderFahrsteig
  deriving DecidableEq, Repr

/-- § 9 Abs 2 (Lesart 2). -/
def abs2Erfuellt (fehlschluss oeffnungen umwehrung lasttraegerFehlschluss : Bool) : Bool :=
  fehlschluss && oeffnungen && (umwehrung || lasttraegerFehlschluss)

/-- § 9 Abs 2 bis 5 und § 10 Abs 3: längster Abstand der Betriebskontrolle am Tag `stichtag`. `none` vor dem 1. Juli 2017. Eine
    längere Anordnung der Behörde (§ 9 Abs 7) ist nicht eingerechnet. -/
def kontrollAbstand (stichtag : Datum) : Anlage → Option Abstand
  | a => if stichtag.lt ⟨2017, 7, 1⟩ then none else some (match a with
    | .person f o u l abs3 => if abs3 then .vierMonate else if abs2Erfuellt f o u l then .eineWoche else .betriebstag
    | .treppenschraeg => .eineWoche
    | .gueter => .eineWoche
    | .fahrtreppeOderFahrsteig => .taeglich)

/-! ## Überprüfung: Vorverlegung und Erstprüfung -/

/-- § 6 Abs 1 letzter Satz: der Stichtag darf in begründeten Fällen, in Absprache mit dem Prüfer und ‚innerhalb der vorgesehenen
    Frist‘ (Tatsache) um höchstens sechs Monate vorverlegt werden; die Vorverlegung ist im Aufzugsbuch einzutragen. -/
def vorverlegungZulaessig (alt neu : Datum) (begruendet absprache innerhalbFrist imBuchEingetragen : Bool) : Bool :=
  begruendet && absprache && innerhalbFrist && imBuchEingetragen && neu.le alt && alt.le (neu.plusMonate 6)

/-- § 11 Abs 3 der Verordnung: erst durch die Novelle 2009 erfasste Anlagen waren ‚erstmals innerhalb eines Jahres ab Inkrafttreten‘
    (27. März 2010) zu überprüfen. -/
def erstpruefungRechtzeitig (tag : Datum) : Wertung := rechtzeitigMitOderOhneVerschiebung ⟨2011, 3, 27⟩ tag

/-! ## Sätze -/

/-- Ist in den acht Wochen untersagt worden, hilft weder die Feststellung noch der mängelfreie Befund. -/
theorem untersagt_in_der_frist (a t u : Datum) (f b : Bool) (h : t.lt ⟨2023, 1, 1⟩ = false) (hu : u.le t = true)
    (hf : rechtzeitigMitOderOhneVerschiebung (a.plusTage 56) u = .ja) :
    benuetzung a t false (some u) f b = some .untersagt := by
  simp [benuetzung, h, Option.filter, hu, hf]

/-- Jeder Grund führt zur Sperrpflicht. -/
theorem sperre_bei_jedem_grund (g : Sperrgrund) (gs : List Sperrgrund) : zuSperren (g :: gs) = true := by
  simp [zuSperren]

/-- Ohne behördliche Anordnung (§ 9 Abs 7) gibt es vier Monate nur bei Personenaufzügen, die § 7 Abs 3 HBV erfüllen. -/
theorem vier_monate_nur_mit_abs3 (s : Datum) (a : Anlage) (h : kontrollAbstand s a = some .vierMonate) :
    ∃ f o u l, a = .person f o u l true := by
  unfold kontrollAbstand at h
  split at h
  · cases h
  · cases a with
    | person f o u l abs3 =>
      cases abs3 with
      | true => exact ⟨f, o, u, l, rfl⟩
      | false =>
        simp only [Bool.false_eq_true, ite_false] at h
        split at h <;> simp at h
    | treppenschraeg => simp at h
    | gueter => simp at h
    | fahrtreppeOderFahrsteig => simp at h

/-- Die Vorverlegung verschiebt nie nach hinten. -/
theorem vorverlegung_nie_spaeter (a n : Datum) (b c d e : Bool) (h : vorverlegungZulaessig a n b c d e = true) : n.le a = true := by
  unfold vorverlegungZulaessig at h
  simp only [Bool.and_eq_true] at h
  exact h.1.2

/-- Ohne Zustimmung, Bekanntgabe oder Eintragung bleibt es beim Eigentümer. -/
theorem ohne_eintragung_eigentuemer (z b m : Bool) : strafadressat .eigentuemer z b false m = .eigentuemer := by
  cases z <;> cases b <;> simp [strafadressat]

/-! ## Beispiele: Nicht-Leerheit und Grenzen -/

/- Anzeige am 1. Februar 2027 (Montag): 56 Tage später ist der 29. März (Ostermontag). -/
example : benuetzung ⟨2027, 2, 1⟩ ⟨2027, 3, 29⟩ false none false false = some .nichtZulaessig := by decide +kernel
example : benuetzung ⟨2027, 2, 1⟩ ⟨2027, 3, 30⟩ false none false false = some .offen := by decide +kernel
example : benuetzung ⟨2027, 2, 1⟩ ⟨2027, 3, 31⟩ false none false false = some .erlaubt := by decide +kernel
example : benuetzung ⟨2027, 2, 1⟩ ⟨2027, 2, 2⟩ false none true false = some .erlaubt := by decide +kernel
example : benuetzung ⟨2027, 2, 1⟩ ⟨2027, 2, 2⟩ false none false true = some .provisorisch := by decide +kernel
example : benuetzung ⟨2027, 2, 1⟩ ⟨2027, 3, 30⟩ false none false true = some .provisorisch := by decide +kernel
example : benuetzung ⟨2027, 2, 1⟩ ⟨2027, 6, 1⟩ false (some ⟨2027, 3, 1⟩) true true = some .untersagt := by decide +kernel
example : benuetzung ⟨2027, 2, 1⟩ ⟨2027, 6, 1⟩ false (some ⟨2027, 5, 3⟩) false false = some .offen := by decide +kernel
/- Vor der späteren Untersagung zählt sie noch nicht. -/
example : benuetzung ⟨2027, 2, 1⟩ ⟨2027, 2, 2⟩ false (some ⟨2027, 3, 1⟩) false true = some .provisorisch := by decide +kernel
example : benuetzung ⟨2027, 2, 1⟩ ⟨2027, 6, 1⟩ true none true true = some .offen := by decide +kernel
example : benuetzung ⟨2022, 11, 1⟩ ⟨2022, 12, 31⟩ false none true true = none := by decide
example : benuetzung ⟨2022, 11, 1⟩ ⟨2023, 1, 1⟩ false none true true = some .erlaubt := by decide
example := untersagt_in_der_frist ⟨2027, 2, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 3, 1⟩ true true (by decide) (by decide) (by decide +kernel)

/- Mängelfrist bis Freitag, 14. August 2026 (Samstag, 15. August ist Feiertag). -/
example : anzeigeAnBehoerde false false ⟨2026, 8, 14⟩ ⟨2026, 8, 14⟩ = .nein := by decide +kernel
example : anzeigeAnBehoerde false false ⟨2026, 8, 14⟩ ⟨2026, 8, 15⟩ = .ja := by decide +kernel
/- Mängelfrist bis Samstag, 1. August 2026: Montag, 3. August, offen. -/
example : anzeigeAnBehoerde false false ⟨2026, 8, 1⟩ ⟨2026, 8, 3⟩ = .offen := by decide +kernel
example : anzeigeAnBehoerde false false ⟨2026, 8, 1⟩ ⟨2026, 8, 4⟩ = .ja := by decide +kernel
example : anzeigeAnBehoerde true false ⟨2026, 8, 1⟩ ⟨2026, 9, 4⟩ = .nein := by decide +kernel
example : anzeigeAnBehoerde true true ⟨2026, 8, 1⟩ ⟨2026, 8, 1⟩ = .ja := by decide +kernel
example : behoerdeBetrautPruefer false = true := by decide
example : behoerdeBetrautPruefer true = false := by decide

example : betriebEinzustellen true false = true := by decide
example : betriebEinzustellen false true = true := by decide
example : betriebEinzustellen false false = false := by decide
example : wiederbetreibbar true false = false := by decide
example : wiederbetreibbar false true = false := by decide
example : wiederbetreibbar true true = true := by decide
example : zuSperren [] = false := by decide
example : zuSperren [.nichtVorschriftsgemaess] = true := sperre_bei_jedem_grund _ _
example : zuSperren [.nichtRegelmaessigGeprueft] = true := by decide
example : zuSperren [.faelleAbs5] = true := by decide
example : nachSperreBenuetzbar true false = false := by decide
example : nachSperreBenuetzbar false true = false := by decide
example : nachSperreBenuetzbar true true = true := by decide

example : strafadressat .eigentuemer true true true false = .betrautePerson := by decide
example : strafadressat .eigentuemer true true true true = .eigentuemer := by decide
example : strafadressat .eigentuemer false true true false = .eigentuemer := by decide
example : strafadressat .eigentuemer true false true false = .eigentuemer := by decide
example : strafadressat .eigentuemer true true false false = .eigentuemer := ohne_eintragung_eigentuemer _ _ _
example : strafadressat .andere true true true false = .taeterSelbst := by decide
example : hoechststrafeCent ⟨2026, 1, 15⟩ = some 2200000 := by decide
example : hoechststrafeCent ⟨2009, 12, 29⟩ = some 2200000 := by decide
example : hoechststrafeCent ⟨2009, 12, 28⟩ = none := by decide

example : waerterGeeignet 17 .ja .ja .ja = .nein := by decide
example : waerterGeeignet 18 .ja .ja .ja = .ja := by decide
example : waerterGeeignet 18 .ja .offen .ja = .offen := by decide
example : waerterGeeignet 18 .nein .ja .ja = .nein := by decide
example : waerterGeeignet 18 .ja .ja .nein = .nein := by decide
example : befreiungRechtzeitig 30 = true := by decide
example : befreiungRechtzeitig 31 = false := by decide

example : kontrollAbstand ⟨2026, 1, 15⟩ (.person true true true false false) = some .eineWoche := by decide
example : kontrollAbstand ⟨2026, 1, 15⟩ (.person true true false true false) = some .eineWoche := by decide
example : kontrollAbstand ⟨2026, 1, 15⟩ (.person true true false false false) = some .betriebstag := by decide
example : kontrollAbstand ⟨2026, 1, 15⟩ (.person false true true true false) = some .betriebstag := by decide
example : kontrollAbstand ⟨2026, 1, 15⟩ (.person true false true true false) = some .betriebstag := by decide
example : kontrollAbstand ⟨2026, 1, 15⟩ (.person false false false false true) = some .vierMonate := by decide
example : kontrollAbstand ⟨2026, 1, 15⟩ .treppenschraeg = some .eineWoche := by decide
example : kontrollAbstand ⟨2026, 1, 15⟩ .gueter = some .eineWoche := by decide
example : kontrollAbstand ⟨2026, 1, 15⟩ .fahrtreppeOderFahrsteig = some .taeglich := by decide
example : kontrollAbstand ⟨2017, 6, 30⟩ .gueter = none := by decide
example : kontrollAbstand ⟨2017, 7, 1⟩ .gueter = some .eineWoche := by decide
example := vier_monate_nur_mit_abs3 ⟨2026, 1, 15⟩ (.person false false false false true) (by decide)

/- Abs 2 und Abs 3 zugleich (Lesart 1): vier Monate, nicht eine Woche. -/
theorem abs3_vor_abs2 : abs2Erfuellt true true true true = true ∧
    kontrollAbstand ⟨2026, 1, 15⟩ (.person true true true true true) = some .vierMonate := by decide

example : vorverlegungZulaessig ⟨2027, 7, 1⟩ ⟨2027, 1, 1⟩ true true true true = true := by decide
example : vorverlegungZulaessig ⟨2027, 7, 2⟩ ⟨2027, 1, 1⟩ true true true true = false := by decide
example : vorverlegungZulaessig ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ true true true true = false := by decide
example : vorverlegungZulaessig ⟨2027, 7, 1⟩ ⟨2027, 1, 1⟩ false true true true = false := by decide
example : vorverlegungZulaessig ⟨2027, 7, 1⟩ ⟨2027, 1, 1⟩ true false true true = false := by decide
example : vorverlegungZulaessig ⟨2027, 7, 1⟩ ⟨2027, 1, 1⟩ true true false true = false := by decide
example : vorverlegungZulaessig ⟨2027, 7, 1⟩ ⟨2027, 1, 1⟩ true true true false = false := by decide
example := vorverlegung_nie_spaeter ⟨2027, 7, 1⟩ ⟨2027, 1, 1⟩ true true true true (by decide)

/- 27. März 2011 ist ein Sonntag: am Montag offen, am Dienstag zu spät. -/
example : erstpruefungRechtzeitig ⟨2011, 3, 27⟩ = .ja := by decide +kernel
example : erstpruefungRechtzeitig ⟨2011, 3, 28⟩ = .offen := by decide +kernel
example : erstpruefungRechtzeitig ⟨2011, 3, 29⟩ = .nein := by decide +kernel

end AustrianLawLean.OoeAufzG.Betrieb
