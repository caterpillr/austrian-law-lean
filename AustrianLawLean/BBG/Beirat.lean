import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bundesbehindertenbeirat und Kommission: Besetzung, Funktionsperiode, Sitzungen (§§ 8a bis 12 BBG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Bundesbehindertengesetz (BBG), Gesetzesnummer `10008713`:
§ 8a (`NOR40271108`), § 9 (`NOR40263886`), § 10 (`NOR40271109`), § 11 (`NOR40100641`), § 12 (`NOR40263888`), § 55 (`NOR40263963`).
Zum Vergleich gelesen: die Fassung am 18. Juli 2024 (§ 9 `NOR40215256`, seit 1. 1. 2020; § 12 `NOR40100642`, seit 26. 10. 2008).

Zitate:
* **§ 9 Abs 4 BBG:** „Die Funktionsperiode des Bundesbehindertenbeirates beträgt fünf Jahre. Nach Ablauf der Funktionsperiode hat
  der alte Beirat die Geschäfte so lange weiterzuführen, bis der neue Beirat zusammentritt.“
* **§ 10 Abs 4 BBG:** „Wird der Vorschlag nicht innerhalb von zwei Monaten nach Einladung durch den Bundesminister oder die
  Bundesministerin für Soziales, Gesundheit, Pflege und Konsumentenschutz erstattet, so verringert sich für die Dauer der
  Nichtausübung des Vorschlagsrechtes die Mitgliederzahl des Bundesbehindertenbeirates um die Anzahl der nicht zur Besetzung
  vorgeschlagenen Mitglieder.“
* **§ 11 Abs 1 BBG:** „Beiratsmitglied kann nur sein, wer in den Nationalrat wählbar ist. Bei Staatsangehörigen von
  Vertragsparteien des Abkommens über den Europäischen Wirtschaftsraum sowie der Schweizerischen Eidgenossenschaft ist vom
  Erfordernis der Staatsbürgerschaft abzusehen.“
* **§ 12 Abs 1 BBG:** „Die Sitzungen des Beirates werden vom Vorsitzenden oder von der Vorsitzenden nach Bedarf einberufen,
  mindestens aber einmal im Jahr. Der Beirat ist auch dann einzuberufen, wenn mindestens ein Drittel seiner Mitglieder dies
  unter schriftlicher Bekanntgabe des Verhandlungsgegenstandes beantragt.“
* **§ 12 Abs 3 BBG:** „Wenn alle Mitglieder ordnungsgemäß geladen sind, ist der Beirat bei Anwesenheit von mindestens der Hälfte
  seiner Mitglieder beschlussfähig. Wurden die Mitglieder ordnungsgemäß geladen, ist der Beirat auch dann beschlussfähig, wenn
  nach Ablauf von 30 Minuten ab dem anberaumten Sitzungsbeginn weniger als die Hälfte der geladenen Mitglieder anwesend ist. Er
  fasst seine Beschlüsse mit einfacher Mehrheit der abgegebenen Stimmen. Bei Stimmengleichheit entscheidet die Stimme des
  Vorsitzenden oder der Vorsitzenden.“
* **§ 55 Abs 7 BBG:** „Mit Inkrafttreten dieses Gesetzes sind die in diesem Gesetz vorgesehenen befristeten Funktionsperioden
  anzuwenden, wobei die Zeit der bisherigen Funktionsperioden auf die neuen Funktionsperioden anzurechnen ist. Bei Bestellungen
  auf unbestimmte Zeit beginnt die Funktionsperiode mit Inkrafttreten des BGBl. I Nr. 98/2024.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "BBG §9"` (Justiz), 0 Treffer. Nur § 9 wurde abgefragt, nicht die
übrigen der §§ 8 bis 12; die Entscheidungstexte wurden nicht durchsucht.

## Befunde

* **Die Behindertenorganisationen haben im Beirat so viele Sitze wie Ministerien, Länder und Sozialversicherung zusammen:** Bei P Parlamentsparteien und M Ministerien sind es P + 2 M + 18 stimmberechtigte
  Mitglieder (`mitglieder_formel`), davon M + 4 aus den organisierten Gruppen.
* **Eine alte Funktionsperiode von vier Jahren, die am 19. Juli 2024 noch lief, dauert fünf Jahre (`beirat_laufend_fuenf`,
  *Lesart* des § 55 Abs 7).**
* **Die Sitzung ist nach einer halben Stunde auch unter der Hälfte beschlussfähig (`nach_dreissig_minuten`),** sobald ordnungsgemäß
  geladen wurde.

## Geltungsbeginn

Die §§ 9, 10 und 12 gelten in der modellierten Fassung seit 19. Juli 2024 (BGBl. I Nr. 98/2024, § 54 Abs 25 BBG), § 10 Abs 3
rückwirkend ab demselben Tag. Frühere Werte: Funktionsperiode vier Jahre und Einladungsfrist 14 Tage in den Fassungen am
18. Juli 2024; für Stichtage vor dem 1. Jänner 2020 (Funktionsperiode) und vor dem 26. Oktober 2008 (Einladung) antwortet das
Modell `none`.

## Nicht modelliert

* @nicht-modelliert p8a/abs1/satz3: Befugnis, Fachleute beizuziehen.
* @nicht-modelliert p8a/abs1/satz4: Teilnahmerecht einer Vertretung des Ministeriums mit beratender Stimme.
* @nicht-modelliert p8a/abs2/satz2: Mitteilung der Namen an das Ministerium.
* @nicht-modelliert p8a/abs3/satz2: Protokollpflicht.
* @nicht-modelliert p8a/abs3/satz3: Übermittlung des Protokolls.
* @nicht-modelliert p8a/abs3/satz4: Sitzungen nicht öffentlich.
* @nicht-modelliert p8a/abs3/satz5: Befugnis, die Veröffentlichung vorzuschlagen.
* @nicht-modelliert p8a/abs4: Geschäftsordnung und ihre Genehmigung.
* @nicht-modelliert p8a/abs5: Bürogeschäfte durch den Österreichischen Behindertenrat.
* @nicht-modelliert p8a/abs6: Weiterführung (Verweis auf § 9 Abs 4, hier `geschaeftsfuehrung`), Ehrenamt, Reisekosten nach dem GebAG.
* @nicht-modelliert p8a/abs7: jährlicher Tätigkeitsbericht.
* @nicht-modelliert p9/abs2: Vorsitz durch die Bundesministerin oder den Bundesminister oder eine Vertretung.
* @nicht-modelliert p9/abs3: Befugnis, Fachleute beizuziehen.
* @nicht-modelliert p9/abs5: Bürogeschäfte durch das Ministerium.
* @nicht-modelliert p10/abs1: Vorschlagsrechte der Stellen (Organisationsregel; die Zahlen stehen in `mitglieder`).
* @nicht-modelliert p10/abs2: Konsultationen und Auswahl nach pluralistischen Kriterien.
* @nicht-modelliert p10/abs3: Veröffentlichung der Besetzungsvorschläge.
* @nicht-modelliert p10/abs5: Ersatzmitglieder „in der erforderlichen Anzahl“.
* @nicht-modelliert p11/abs2: Ehrenamt und Reisekosten nach dem GebAG.
* @nicht-modelliert p12/abs4: Protokoll.
* @nicht-modelliert p12/abs5: Übermittlung der Beschlüsse an die Bundesregierung.
* @nicht-modelliert p12/abs3/satz5: Vermerk im Protokoll bei Abweichung vom Vorschlag der Kommission.
* @nicht-modelliert p55/abs1: Abschnitt IVa für Rentenansprüche aus Versicherungsfällen bis 2003 (aufgehoben).
* @nicht-modelliert p55/abs2: Ansuchen an den Nationalfonds vor der Novelle 2001 (Übergang des Fonds).
* @nicht-modelliert p55/abs3: anhängige Berufungsverfahren 2002.
* @nicht-modelliert p55/abs4: anhängige Verfahren zu § 41 im Jahr 2010.
* @nicht-modelliert p55/abs5: Neufestsetzung des Grades nach dem 31. 8. 2013, siehe `BBG.Behindertenpass`.
* @nicht-modelliert p55/abs6: am 31. 12. 2010 anhängige Verfahren nach § 36.
* Die Aufgaben nach §§ 8 und 13 BBG; auch die Pflicht der Bundesregierung, den Beirat zu hören (§ 8 Abs 3 Satz 1), und die
  Einladung zur erstmaligen Sitzung der Kommission binnen sechs Monaten (§ 8 Abs 3 Satz 6).

## Annahmen

* `vorschlagRechtzeitig` hat keinen Stichtag; die zwei Monate nach § 10 Abs 4 werden ab der Einladung in Monaten gezählt (Annahme).

Die Tage sind gültige Kalendertage. „Innerhalb von zwei Monaten“ rechnet ab dem Tag der Einladung (`Datum.plusMonate`); ob das
Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, sagt das BBG nicht (offen zwischen beiden Enden).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8a bis 12 BBG: Bundesbehindertenbeirat und Kommission | `mitglieder_formel`, `beirat_laufend_fuenf`

namespace AustrianLawLean.BBG.Beirat

open Grundlagen Grundlagen.Wertung Grundlagen.Fristende

/-- Inkrafttreten des BGBl. I Nr. 98/2024 (Fassung der §§ 9, 10 und 12 mit fünf Jahren). -/
def reform : Datum := ⟨2024, 7, 19⟩

/-- § 9 Abs 4 Satz 1: Länge der Funktionsperiode des Beirates in Jahren am Stichtag; `none` vor der ältesten gelesenen Fassung.
    @key p9/abs4/satz1 -/
def periodeJahre (stichtag : Datum) : Option Nat :=
  if Datum.le reform stichtag then some 5
  else if Datum.le ⟨2020, 1, 1⟩ stichtag then some 4
  else none

/-- § 9 Abs 4 Satz 1 mit § 55 Abs 7: Jahre einer Periode, die am Tag `beginn` (ab 1. 1. 2020) begann. Lief sie bei Inkrafttreten der
    Novelle noch (Ende nach vier Jahren nach dem 19. 7. 2024), gilt die neue Länge und die Zeit wird angerechnet (*Lesart*). Fällt der
    vierte Jahrestag genau auf diesen Tag, ist offen, ob sie noch lief (`none`). Nach der alten Fassung zählt die Weiterführung
    durch den alten Beirat auf die neue Periode: Dann ist `beginn` der Ablauf der Vorgängerperiode, nicht das Zusammentreten.
    @key p9/abs4/satz1 p55/abs7/satz1 -/
def periodeEnde (beginn : Datum) : Option Datum :=
  if Datum.lt beginn ⟨2020, 1, 1⟩ then none
  else if Datum.plusJahre beginn 4 = reform then none
  else if Datum.le reform (Datum.plusJahre beginn 4) then some (Datum.plusJahre beginn 5)
  else some (Datum.plusJahre beginn 4)

/-- § 9 Abs 4 Satz 2: Der alte Beirat führt die Geschäfte, solange die Periode läuft oder der neue noch nicht zusammengetreten ist.
    @key p9/abs4/satz2 -/
def geschaeftsfuehrung (periodeAbgelaufen neuerZusammengetreten : Bool) : Bool :=
  !periodeAbgelaufen || !neuerZusammengetreten

/-- § 9 Abs 1: Zahl der stimmberechtigten Mitglieder nach den Ziffern, bei `parteien` im Nationalrat vertretenen Parteien und
    `ministerien` Bundesministerien (Z 6: je drei Personen für Dienstgeber und Dienstnehmer). -/
structure Sitze where
  /-- Z 1 Vorsitz. -/
  vorsitz : Nat
  /-- Z 2 Parteien. -/
  parteien : Nat
  /-- Z 3 Ministerien. -/
  ministerien : Nat
  /-- Z 4 Länder. -/
  laender : Nat
  /-- Z 5 Dachverband. -/
  dachverband : Nat
  /-- Z 6 Sozialpartner. -/
  sozialpartner : Nat
  /-- Z 7 Organisationen. -/
  organisierte : Nat
  /-- Z 8 Behindertenanwalt. -/
  anwalt : Nat
  /-- Z 9 Vorsitz des Monitoringausschusses. -/
  monitoring : Nat
  /-- Z 10 Seniorenrat. -/
  seniorenrat : Nat
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Z 1 bis 10. @key p9/abs1 -/
def sitze (parteien ministerien : Nat) : Sitze :=
  { vorsitz := 1, parteien := parteien, ministerien := ministerien, laender := 3, dachverband := 1, sozialpartner := 3 + 3,
    organisierte := ministerien + 3 + 1, anwalt := 1, monitoring := 1, seniorenrat := 1 }

/-- Summe der Sitze. @key p9/abs1 -/
def mitglieder (s : Sitze) : Nat :=
  s.vorsitz + s.parteien + s.ministerien + s.laender + s.dachverband + s.sozialpartner + s.organisierte + s.anwalt + s.monitoring +
    s.seniorenrat

/-- § 9 Abs 1 am Stichtag: Die Zusammensetzung in dieser Gestalt gilt seit dem 19. 7. 2024; vorher `none`. @key p9/abs1 -/
def sitzeAm (stichtag : Datum) (parteien ministerien : Nat) : Option Sitze :=
  if Datum.lt stichtag reform then none else some (sitze parteien ministerien)

example : sitzeAm ⟨2024, 7, 18⟩ 5 13 = none ∧ sitzeAm ⟨2024, 7, 19⟩ 5 13 = some (sitze 5 13) := by decide

/-- § 9 Abs 1 Z 7: so viele wie die Vertreter der Ministerien, der Länder und des Dachverbandes. (Ausgewiesen: folgt aus der
Definition.) -/
theorem organisierte_so_viele_wie_staat (p m : Nat) :
    (sitze p m).organisierte = (sitze p m).ministerien + (sitze p m).laender + (sitze p m).dachverband := rfl

/-- Bei P Parteien und M Ministerien: P + 2 M + 18. -/
theorem mitglieder_formel (p m : Nat) : mitglieder (sitze p m) = p + 2 * m + 18 := by
  simp [mitglieder, sitze]; omega

example : mitglieder (sitze 5 13) = 49 := by decide
example : (sitze 5 13).organisierte = 17 := by decide

/-- Antwort zum Vorschlagsrecht nach § 10 Abs 4. -/
def vorschlagRechtzeitig (einladung vorschlag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate einladung 2) vorschlag

/-- § 10 Abs 4: Mitgliederzahl des Beirates, wenn `nichtVorgeschlagen` Mitglieder wegen eines nicht erstatteten Vorschlags fehlen;
    solange der Vorschlag nicht erstattet ist und nur, wenn die zwei Monate ab der Einladung abgelaufen sind (`fristAbgelaufen`). Die Kürzung endet mit der Ausübung des Vorschlagsrechts (hier `0`). Vorsitz, Anwalt und
    Monitoringvorsitz hängen an keinem Vorschlag, mehr als die übrigen können also nicht fehlen (`none`). Ob Z 7 bei fehlenden
    Ministerienvertretern mitschrumpft, entscheidet die Eingabe (*nicht geregelt*). @key p10/abs4 -/
def mitgliederzahl (stichtag : Datum) (parteien ministerien nichtVorgeschlagen : Nat)
    (fristAbgelaufen : Bool) : Option Nat :=
  (sitzeAm stichtag parteien ministerien).bind fun s =>
    if mitglieder s < nichtVorgeschlagen + 3 then none else some (mitglieder s - (if fristAbgelaufen then nichtVorgeschlagen else 0))

/-- Jedes nicht vorgeschlagene Mitglied mindert die Zahl um eins. -/
theorem mitgliederzahl_kuerzung (p m n : Nat) (h : n + 3 ≤ mitglieder (sitze p m)) :
    (mitgliederzahl ⟨2026, 1, 1⟩ p m n true).map (· + n) = some (mitglieder (sitze p m)) := by
  have hs : sitzeAm ⟨2026, 1, 1⟩ p m = some (sitze p m) := by
    have : Datum.lt ⟨2026, 1, 1⟩ reform = false := by decide
    simp [sitzeAm, this]
  have hn : ¬ mitglieder (sitze p m) < n + 3 := by omega
  simp [mitgliederzahl, hs, hn]; omega

example : mitgliederzahl ⟨2026, 1, 1⟩ 5 13 6 true = some 43 := by decide
example : mitgliederzahl ⟨2026, 1, 1⟩ 5 13 6 false = some 49 := by decide
example : mitgliederzahl ⟨2026, 1, 1⟩ 5 13 49 true = none := by decide
example : mitgliederzahl ⟨2024, 1, 1⟩ 5 13 6 true = none := by decide

example : vorschlagRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ = .ja := by decide +kernel
example : vorschlagRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = .offen := by decide +kernel
example : vorschlagRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = .nein := by decide +kernel

/-- Staatsangehörigkeit für § 11 Abs 1 Satz 2. -/
inductive Staatsangehoerigkeit where
  /-- Österreich. -/
  | oesterreich
  /-- EWR-Vertragspartei (ohne Österreich). -/
  | ewr
  /-- Schweiz. -/
  | schweiz
  /-- Andere. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 11 Abs 1: Mitglied kann sein, wer in den Nationalrat wählbar ist; bei EWR- und Schweizer Staatsangehörigen ohne das Erfordernis
    der Staatsbürgerschaft. `sonstWaehlbar`: die übrigen Voraussetzungen der Wählbarkeit (Alter, kein Ausschluss).
    @key p11/abs1 -/
def beiratsfaehig (s : Staatsangehoerigkeit) (sonstWaehlbar : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (s != .sonstige)) sonstWaehlbar

theorem beiratsfaehig_drittstaat (w : Wertung) : beiratsfaehig .sonstige w = .nein := by cases w <;> rfl

theorem beiratsfaehig_schweiz (w : Wertung) : beiratsfaehig .schweiz w = w := by cases w <;> rfl

example : beiratsfaehig .ewr .ja = .ja := by decide
example : beiratsfaehig .oesterreich .nein = .nein := by decide
example : beiratsfaehig .oesterreich .offen = .offen := by decide

/-- § 12 Abs 1 Satz 1: mindestens eine Sitzung im Jahr. @key p12/abs1/satz1 -/
def genugSitzungen (sitzungenImJahr : Nat) : Bool := decide (1 ≤ sitzungenImJahr)

/-- § 12 Abs 1 Satz 2: Einberufung auf Antrag, wenn mindestens ein Drittel der Mitglieder ihn schriftlich samt Gegenstand stellt.
    @key p12/abs1/satz2 -/
def einzuberufen (mitglieder antragsteller : Nat) (schriftlichMitGegenstand : Bool) : Bool :=
  schriftlichMitGegenstand && decide (mitglieder ≤ 3 * antragsteller)

theorem einzuberufen_gdw (m a : Nat) : einzuberufen m a true = true ↔ m ≤ 3 * a := by simp [einzuberufen]

example : einzuberufen 49 17 true = true := by decide
example : einzuberufen 49 16 true = false := by decide
example : einzuberufen 49 30 false = false := by decide

/-- § 12 Abs 2: Einladungsfrist in Tagen, mit der Tagesordnung „nach Möglichkeit“ (Sollvorschrift ohne Rechtsfolge); `none` vor dem
    26. 10. 2008. @key p12/abs2 -/
def einladungTage (stichtag : Datum) : Option Nat :=
  if Datum.le reform stichtag then some 21
  else if Datum.le ⟨2008, 10, 26⟩ stichtag then some 14
  else none

/-- § 12 Abs 3 Satz 1 und 2: beschlussfähig, wenn alle ordnungsgemäß geladen sind und mindestens die Hälfte anwesend ist, oder
    nach 30 Minuten. Ohne ordnungsgemäße Ladung sagt der Text nichts (`offen`). @key p12/abs3/satz1-2 -/
def beschlussfaehig (ordnungsgemaessGeladen : Bool) (mitglieder anwesend minutenNachBeginn : Nat) : Wertung :=
  if ordnungsgemaessGeladen then Wertung.ofBool (decide (mitglieder ≤ 2 * anwesend) || decide (30 ≤ minutenNachBeginn))
  else .offen

/-- § 12 Abs 3 Satz 2: Nach 30 Minuten genügt jede Zahl. -/
theorem nach_dreissig_minuten (m a t : Nat) (h : 30 ≤ t) : beschlussfaehig true m a t = .ja := by
  simp [beschlussfaehig, h, Wertung.ofBool]

/-- Vor Ablauf der 30 Minuten zählt nur die Hälfte. -/
theorem vor_dreissig_minuten (m a t : Nat) (h : t < 30) : beschlussfaehig true m a t = Wertung.ofBool (decide (m ≤ 2 * a)) := by
  simp [beschlussfaehig, show ¬ 30 ≤ t by omega]

example : beschlussfaehig true 49 25 0 = .ja := by decide
example : beschlussfaehig true 49 24 29 = .nein := by decide
example : beschlussfaehig true 49 1 30 = .ja := by decide
example : beschlussfaehig false 49 49 0 = .offen := by decide

/-- § 12 Abs 3 Satz 3 und 4: Beschluss mit einfacher Mehrheit der abgegebenen Stimmen; bei Gleichstand entscheidet die Stimme des
    Vorsitzes (`vorsitzDafuer`). @key p12/abs3/satz3-4 -/
def angenommen (dafuer dagegen : Nat) (vorsitzDafuer : Bool) : Bool :=
  decide (dagegen < dafuer) || (decide (dafuer = dagegen) && vorsitzDafuer)

theorem mehrheit_ohne_vorsitz (d g : Nat) (h : g < d) (v : Bool) : angenommen d g v = true := by simp [angenommen, h]

theorem gleichstand_vorsitz (n : Nat) (v : Bool) : angenommen n n v = v := by simp [angenommen]

theorem minderheit_nie (d g : Nat) (h : d < g) (v : Bool) : angenommen d g v = false := by
  simp [angenommen, show ¬ g < d by omega, show d ≠ g by omega]

example : angenommen 20 20 true = true := by decide
example : angenommen 19 20 true = false := by decide

/-- § 12 Abs 6 Z 1 bis 3: Gründe, bei deren Vorliegen zu entheben ist. -/
structure Enthebungsgrund where
  /-- Z 1 eigener Antrag. -/
  eigenerAntrag : Bool
  /-- Z 2 Antrag der vorschlagenden Stelle. -/
  antragDerStelle : Bool
  /-- Z 3 Vernachlässigung der Pflichten. -/
  vernachlaessigung : Wertung
  deriving Repr

/-- § 12 Abs 6: „jedenfalls“ zu entheben. Fehlen alle Gründe, sagt der Text nichts über eine Enthebung aus anderem Grund; das Modell
    fragt nur, ob sie nach Z 1 bis 3 geboten ist. @key p12/abs6 -/
def mussEnthoben (g : Enthebungsgrund) : Wertung :=
  Wertung.oder (Wertung.ofBool (g.eigenerAntrag || g.antragDerStelle)) g.vernachlaessigung

theorem bbg_antrag_genuegt (w : Wertung) (b : Bool) : mussEnthoben ⟨true, b, w⟩ = .ja := by cases b <;> cases w <;> rfl

example : mussEnthoben ⟨false, true, .nein⟩ = .ja := by decide
example : mussEnthoben ⟨false, false, .ja⟩ = .ja := by decide
example : mussEnthoben ⟨false, false, .nein⟩ = .nein := by decide
example : mussEnthoben ⟨false, false, .offen⟩ = .offen := by decide

/-! ## Kommission (§ 8a) -/

/-- § 8a Abs 1 Satz 1 und 2: Mitglied der Kommission ist, wer dem Beirat nach § 9 Abs 1 Z 7 bis 9 angehört; mit dem Ende dieser
    Mitgliedschaft endet auch die in der Kommission. @key p8a/abs1/satz1-2 -/
def inKommission (ziffer : Nat) (imBeirat : Bool) : Bool := imBeirat && decide (7 ≤ ziffer ∧ ziffer ≤ 9)

/-- § 8a Abs 1: Die Kommission hat so viele Mitglieder wie die Z 7 bis 9 Sitze haben. -/
def kommissionGroesse (s : Sitze) : Nat := s.organisierte + s.anwalt + s.monitoring

/-- § 8a am Stichtag: Die Kommission gibt es seit dem 19. 7. 2024; vorher `none`. @key p8a/abs1 -/
def kommissionAm (stichtag : Datum) (parteien ministerien : Nat) : Option Nat :=
  (sitzeAm stichtag parteien ministerien).map kommissionGroesse

example : kommissionAm ⟨2026, 1, 1⟩ 5 13 = some 19 ∧ kommissionAm ⟨2024, 7, 18⟩ 5 13 = none := by decide

theorem kommissionGroesse_formel (p m : Nat) : kommissionGroesse (sitze p m) = m + 6 := by
  simp [kommissionGroesse, sitze]

example : kommissionGroesse (sitze 5 13) = 19 := by decide
example : inKommission 7 true = true := by decide
example : inKommission 10 true = false := by decide
example : inKommission 8 false = false := by decide

/-- § 8a Abs 2 Satz 1: Wahl des Vorsitzes mit einfacher Mehrheit aus der Mitte. Ob „einfache Mehrheit“ die der abgegebenen Stimmen
    ist, sagt § 8a nicht; das Modell verlangt mehr Stimmen als Gegenstimmen (*Lesart*). @key p8a/abs2/satz1 -/
def vorsitzGewaehlt (dafuer dagegen : Nat) : Bool := decide (dagegen < dafuer)

example : vorsitzGewaehlt 10 9 = true := by decide
example : vorsitzGewaehlt 9 9 = false := by decide

/-- § 8a Abs 3 Satz 1: mindestens zwei Sitzungen pro Jahr. @key p8a/abs3/satz1 -/
def kommissionGenugSitzungen (n : Nat) : Bool := decide (2 ≤ n)

example : kommissionGenugSitzungen 2 = true := by decide
example : kommissionGenugSitzungen 1 = false := by decide

/-! ## Beispiele zur Funktionsperiode -/

theorem beirat_laufend_fuenf :
    periodeEnde ⟨2021, 3, 1⟩ = some ⟨2026, 3, 1⟩ ∧ periodeEnde ⟨2020, 3, 1⟩ = some ⟨2024, 3, 1⟩ := by decide +kernel

/-- Die Vorgängerperiode lief am 10. 1. 2022 ab: Die neue endet am 10. 1. 2027, auch wenn der Beirat erst später zusammentrat. -/
example : periodeEnde ⟨2022, 1, 10⟩ = some ⟨2027, 1, 10⟩ := by decide +kernel
example : periodeEnde ⟨2024, 10, 1⟩ = some ⟨2029, 10, 1⟩ := by decide +kernel
example : periodeEnde ⟨2019, 12, 31⟩ = none := by decide
example : periodeJahre ⟨2026, 12, 25⟩ = some 5 ∧ periodeJahre ⟨2024, 7, 18⟩ = some 4 ∧ periodeJahre ⟨2024, 7, 19⟩ = some 5 ∧
    periodeJahre ⟨2019, 12, 31⟩ = none := by decide
example : einladungTage ⟨2026, 1, 1⟩ = some 21 ∧ einladungTage ⟨2024, 7, 18⟩ = some 14 ∧ einladungTage ⟨2008, 1, 1⟩ = none := by
  decide
example : genugSitzungen 0 = false ∧ genugSitzungen 1 = true := by decide
example : geschaeftsfuehrung true false = true ∧ geschaeftsfuehrung true true = false := by decide

end AustrianLawLean.BBG.Beirat
