import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Stichtag

/-!
# Entziehung oder Einschränkung der Lenkberechtigung und die angeordneten Maßnahmen (§ 24 FSG)

Entzogen oder eingeschränkt wird, wem eine Voraussetzung für die Erteilung fehlt. Dazu kommen je nach Anlass Nachschulung, Verkehrscoaching, amtsärztliches Gutachten und verkehrspsychologische Stellungnahme. Wer sie nicht erledigt, bekommt den
Führerschein nicht zurück.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0: § 24 (`NOR40277349`) FSG, Gesetzesnummer `10012723`. Gerechnet wird Abs 1 und 2 ab dem 19. Jänner 2013, Abs 3 ab dem 1. September 2021 (§ 43 Abs 32 FSG), Abs 3a und 6 ab dem 1. September 2009;
davor ist die Antwort `offen`. Die Dauer der Entziehung rechnet `FSG/Entziehung` (§ 26), § 25 und §§ 27 bis 29 rechnet `FSG/EntziehungEnde27`.

§ 24 Abs 1 FSG (Auszug): „Besitzern einer Lenkberechtigung, bei denen die Voraussetzungen für die Erteilung der Lenkberechtigung (§ 3 Abs. 1 Z 2 bis 4) nicht mehr gegeben sind, ist von der Behörde entsprechend den Erfordernissen der Verkehrssicherheit“

§ 24 Abs 1 FSG (Schlussteil): „Für den Zeitraum einer Entziehung der Lenkberechtigung für die Klassen A1, A2, A, B oder F ist auch das Lenken von vierrädrigen Leichtkraftfahrzeugen unzulässig, es sei denn es handelt sich“

§ 24 Abs 1 FSG (Schlussteil): „Bei besonders berücksichtigungswürdigen Gründen kann von der Entziehung der Klasse AM hinsichtlich der Berechtigung zum Lenken von Motorfahrrädern abgesehen werden.“

§ 24 Abs 2 FSG: „Eine Entziehung der Lenkberechtigung für die Klasse B zieht jedenfalls eine Entziehung für die Klassen C (C1) CE(C1E), D(D1) und DE(D1E) nach sich, eine Entziehung einer der Klassen C (C1) CE(C1E), D(D1) oder DE(D1E) zieht die Entziehung der jeweils anderen Klasse nach sich.“

§ 24 Abs 3 FSG (Schlussteil): „Die Behörde hat unbeschadet der Bestimmungen des Abs. 3a und sofern es sich nicht um einen Probeführerscheinbesitzer handelt, bei der erstmaligen Übertretung gemäß § 99 Abs. 1b StVO 1960 ein Verkehrscoaching“

§ 24 Abs 3 FSG (Schlussteil): „so endet die Entziehungsdauer nicht vor Befolgung der Anordnung.“

§ 24 Abs 4 FSG: „Leistet der Besitzer der Lenkberechtigung innerhalb der festgesetzten Frist einem rechtskräftigen Bescheid, mit der Aufforderung, sich amtsärztlich untersuchen zu lassen, die zur Erstattung des amtsärztlichen Gutachtens erforderlichen Befunde zu erbringen oder die Fahrprüfung neuerlich abzulegen, keine Folge, ist ihm die Lenkberechtigung bis zur Befolgung der Anordnung zu entziehen.“

## Rechtsprechung

Abgefragt am 27. 12. 2026: VwGH zur Norm „FSG §24“ (658 Treffer, nur die ersten 50 Titel gesichtet, drei Rechtssätze gelesen), Suchworte beim VwGH (Rechtssätze) und LVwG zu ‚Nachschulung nicht vor Befolgung Erlöschen 18 Monate‘ (je 0 Treffer), OGH „FSG §24“ (1 Treffer, zu den Nachschulungsstellen, nicht einschlägig).

* VwGH 24. 2. 2022, Ra 2021/11/0001 (ECLI:AT:VWGH:2022:RA2021110001.L04): »In solchen Situationen verlängert sich gemäß § 24 Abs. 3 sechster Satz FSG 1997 die Entziehungsdauer ex lege«. Gemeint ist der Fall, dass die Anordnung innerhalb der festgesetzten Dauer gar nicht befolgt werden konnte.
* VwGH 18. 6. 2024, Ra 2022/11/0143 (ECLI:AT:VWGH:2024:RA2022110143.L01): Die Bestimmung verlängert die Entziehung lückenlos; für die Befolgung gilt keine Frist, die über die Entziehungsdauer hinausgeht.
* VwGH 8. 9. 2016, Ra 2014/11/0087 (ECLI:AT:VWGH:2016:RA2014110087.L07): Bloße Bedenken an der Gesundheit hindern die Ausfolgung nicht; entzogen wird erst, wenn sie sich erhärten oder eine rechtskräftige Aufforderung nicht befolgt wird.

## Befunde

**Befund:** Fehlt eine Voraussetzung, wird entzogen oder nur eingeschränkt, je nach Verkehrssicherheit; das Gesetz lässt diese Wahl der Behörde als Wertung (`fsg_reaktion_faelle`).

**Befund:** Der Entzug von A1, A2, A, B oder F verbietet auch das Mopedauto, außer in zwei Fällen (`fsg_mopedauto_faelle`).

**Befund:** Coaching gibt es nur beim ersten Verstoß nach § 99 Abs 1b StVO und nicht für Probeführerscheinbesitzer; beim zweiten innerhalb von fünf Jahren wird eine Nachschulung angeordnet (`fsg_coaching_statt_nachschulung`).

**Befund:** Wird die Anordnung nicht befolgt, endet die Entziehung nicht, auch wenn die festgesetzte Dauer abgelaufen ist (`fsg_dauer_endet_nicht_vor_befolgung`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Nach § 26 Abs 5 gilt eine Übertretung nach Abs 1 als erstmalig, wenn die frühere länger als fünf Jahre zurückliegt; ob dasselbe für das Coaching nach § 24 Abs 3 gilt, sagt § 24 nicht. Das Modell antwortet bei einer länger zurückliegenden Übertretung `offen`.
* § 41 Abs 14 Satz 1 wendet auf Delikte vor dem 1. September 2021 das alte Recht an, Satz 2 nennt für die Frage, ob eine Übertretung nach § 7 Abs 3 Z 4 erstmalig ist, die alte Frist von zwei Jahren. Die Z-3-Regel für Gutachten und Stellungnahme (Satz 5 des Abs 3) nennt Satz 2 nicht, und das alte Recht kannte sie nicht: Ob eine frühere Z-3-Tat vor diesem Tag als erste zählt, ist `offen`.
* § 24 Abs 1 Z 1 verweist auf den achten Satz des Abs 3. Er ist auch nach heutiger Zählung der Satz über die nicht absolvierten Stufen der Mehrphasenausbildung; kein Verweisfehler.

## Annahmen

* Funktionen ohne Datum gelten für den heutigen Text (27. Dezember 2026); frühere Fassungen prüfen sie nicht.
* **Lesart § 41 Abs 14 Satz 2 (Z 4):** Eine frühere Übertretung vor dem 1. September 2021 zählt nur zwei Jahre. Gegenlesart: Die zwei Jahre gelten nur für die Beurteilung dieser alten Tat selbst. Dafür spricht nichts Zwingendes, denn für die alte Tat verweist schon Satz 1 auf das alte Recht.
* Daten der Übertretungen sind Tage der Begehung, die Zeiträume ‚innerhalb von‘ enden am gleichen Monatstag (einschließlich).
* **Lesart:** Die Ausnahme ‚Entziehung der Klasse A mangels gesundheitlicher Eignung, die ausschließlich mit dem Lenken von einspurigen Kraftfahrzeugen zusammenhängt‘ trägt nur, wenn keine anderen Klassen als A, A1 und A2 entzogen sind; mit A1 oder A2 und ohne A ist sie `offen`.
* Ob die Behörde bei Abs 3a von einer Alkoholabhängigkeit ausgeht, ist eine Eingabe (Wertung).

## Nicht modelliert

* Die Befugnis, ‚begleitende Maßnahmen‘ oder ein Gutachten auch ohne Pflichtfall anzuordnen (Ermessen). § 26 Abs 4 Satz 2 (keine begleitenden Maßnahmen bei der ersten Entziehung nach § 26 Abs 3 außer für Probeführerscheinbesitzer) steht in `FSG/Entziehungsdauer26`.
* @nicht-modelliert 10012723/p24/abs3/satz1: Befugnis der Behörde im Einzelfall ohne Tatbestandsvoraussetzung (Ermessen).
* @nicht-modelliert 10012723/p24/abs3/s1/satz2: Befugnis, im Gutachten Stellungnahmen aufzutragen (Ermessen).
* @nicht-modelliert 10012723/p24/abs5: Ermächtigte Einrichtungen und Verordnungsermächtigung ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert 10012723/p24/abs5a: Beitrag der Einrichtungen an den Verkehrssicherheitsfonds, Höhe durch Verordnung.
* @nicht-modelliert 10012723/p24/abs6/satz2: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p24/abs6/z1: Inhalt einer Verordnung.
* @nicht-modelliert 10012723/p24/abs6/z2: Inhalt einer Verordnung.
* @nicht-modelliert 10012723/p24/abs6/z3: Inhalt einer Verordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 24 FSG (Entziehung oder Einschränkung, Mopedauto, Nachschulung, Coaching, Gutachten, Folgen der Nichtbefolgung) | `fsg_mopedauto_faelle`, `fsg_coaching_statt_nachschulung`, `fsg_dauer_endet_nicht_vor_befolgung`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Massnahmen24

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FSG.Klassen (Klasse)

/-- Ab diesem Tag ist § 24 Abs 1 und 2 in der gelesenen Form gerechnet. -/
def stand2013 : Datum := ⟨2013, 1, 19⟩
/-- § 43 Abs 32 FSG: § 24 Abs 3 in der Fassung BGBl. I Nr. 154/2021. -/
def stand2021 : Datum := ⟨2021, 9, 1⟩
/-- § 43 Abs 17 FSG: Abs 3a und 6. -/
def stand2009 : Datum := ⟨2009, 9, 1⟩

/-! ## Abs 1: entziehen oder einschränken -/

/-- Was mit der Lenkberechtigung zu geschehen hat. -/
inductive Reaktion where
  /-- Abs 1 greift nicht: die Voraussetzungen liegen noch vor. -/
  | keine
  | entziehen
  /-- Auflage, Befristung oder Beschränkung; ein neuer Führerschein ist auszustellen. -/
  | einschraenken
  | offen
  deriving DecidableEq, Repr

/-- Abs 1: Fehlt eine Voraussetzung des § 3 Abs 1 Z 2 bis 4 (verkehrszuverlässig, gesund, fachlich befähigt), wird entzogen oder eingeschränkt, ‚entsprechend den Erfordernissen der Verkehrssicherheit‘. Ob eine Einschränkung genügt, ist eine Wertung.
    * @key 10012723/p24/abs1/satz1
    * @key 10012723/p24/abs1/z1
    * @key 10012723/p24/abs1/z2 -/
def reaktion (tag : Datum) (voraussetzungFehlt einschraenkungGenuegt : Wertung) : Reaktion :=
  if tag.lt stand2013 then .offen else
  match voraussetzungFehlt with
  | .nein => .keine
  | .offen => .offen
  | .ja => match einschraenkungGenuegt with
    | .ja => .einschraenken
    | .nein => .entziehen
    | .offen => .offen

theorem fsg_reaktion_faelle :
    reaktion ⟨2026, 1, 1⟩ .nein .offen = .keine ∧ reaktion ⟨2026, 1, 1⟩ .ja .ja = .einschraenken ∧ reaktion ⟨2026, 1, 1⟩ .ja .nein = .entziehen ∧
    reaktion ⟨2026, 1, 1⟩ .ja .offen = .offen ∧ reaktion ⟨2026, 1, 1⟩ .offen .ja = .offen ∧ reaktion ⟨2013, 1, 18⟩ .ja .nein = .offen := by
  decide

/-! ## Schlussteil: Mopedauto und Moped -/

/-- Weshalb die Klassen entzogen sind, soweit es für das Mopedauto zählt. -/
inductive Grund where
  /-- Entziehung nach Abs 3 achter Satz: nicht absolvierte Stufen der Mehrphasenausbildung. -/
  | fehlendeStufe
  /-- Mangelnde gesundheitliche Eignung, ausschließlich wegen des Lenkens einspuriger Fahrzeuge. -/
  | nurEinspurigGesundheit
  | sonst
  deriving DecidableEq, Repr

inductive Mopedauto where
  /-- Lenken von vierrädrigen Leichtkraftfahrzeugen ist unzulässig. -/
  | verboten
  /-- Diese Bestimmung verbietet es nicht; das heißt nicht, dass Sie es lenken dürfen. -/
  | nichtNachDieserRegel
  | offen
  deriving DecidableEq, Repr

def istEinspurklasse (k : Klasse) : Bool := [Klasse.A1, .A2, .A].contains k

/-- Abs 1 Schlussteil Satz 1 bis 3: Für die Dauer einer Entziehung der Klassen A1, A2, A, B oder F ist auch das Mopedauto verboten, außer bei den beiden Ausnahmen.
    * @key 10012723/p24/abs1/s1
    * @key 10012723/p24/abs1/z2 -/
def mopedauto (tag : Datum) (entzogen : List Klasse) (g : Grund) : Mopedauto :=
  if tag.lt stand2013 then .offen
  else if !(entzogen.any fun k => [Klasse.A1, .A2, .A, .B, .F].contains k) then .nichtNachDieserRegel
  else match g with
    | .fehlendeStufe => .nichtNachDieserRegel
    | .nurEinspurigGesundheit =>
      if entzogen.all istEinspurklasse then (if entzogen.contains .A then .nichtNachDieserRegel else .offen) else .verboten
    | .sonst => .verboten

theorem fsg_mopedauto_faelle :
    mopedauto ⟨2026, 1, 1⟩ [.B] .sonst = .verboten ∧ mopedauto ⟨2026, 1, 1⟩ [.F] .sonst = .verboten ∧ mopedauto ⟨2026, 1, 1⟩ [.A1] .sonst = .verboten ∧
    mopedauto ⟨2026, 1, 1⟩ [.C] .sonst = .nichtNachDieserRegel ∧ mopedauto ⟨2026, 1, 1⟩ [.B] .fehlendeStufe = .nichtNachDieserRegel ∧
    mopedauto ⟨2026, 1, 1⟩ [.A] .nurEinspurigGesundheit = .nichtNachDieserRegel ∧ mopedauto ⟨2026, 1, 1⟩ [.A, .B] .nurEinspurigGesundheit = .verboten ∧
    mopedauto ⟨2026, 1, 1⟩ [.A2] .nurEinspurigGesundheit = .offen ∧ mopedauto ⟨2013, 1, 18⟩ [.B] .sonst = .offen := by
  decide

/-- Abs 1 Schlussteil Satz 4 und 5: Bei besonders berücksichtigungswürdigen Gründen darf die Behörde von der Entziehung der Klasse AM für Motorfahrräder absehen (‚kann‘, keine Pflicht), auch wenn AM nur über eine andere Klasse besteht.
    `ja` heißt: die Behörde darf es; ob sie es tut, sagt das Modell nicht. Ob AM nur über § 2 Abs 3 Z 7 besteht, ändert nichts.
    * @key 10012723/p24/abs1/s2/satz1
    * @key 10012723/p24/abs1/s2/satz2 -/
def mopedAbsehenZulaessig (tag : Datum) (besondereGruende : Wertung) (_amNurUeberAndereKlasse : Bool) : Wertung :=
  AustrianLawLean.FSG.Stichtag.seit stand2013 tag besondereGruende

theorem fsg_moped_absehen :
    mopedAbsehenZulaessig ⟨2026, 1, 1⟩ .ja true = .ja ∧ mopedAbsehenZulaessig ⟨2026, 1, 1⟩ .nein true = .nein ∧
    mopedAbsehenZulaessig ⟨2026, 1, 1⟩ .ja false = mopedAbsehenZulaessig ⟨2026, 1, 1⟩ .ja true ∧ mopedAbsehenZulaessig ⟨2013, 1, 18⟩ .ja true = .offen := by
  decide

/-! ## Abs 2: welche Klassen -/

/-- Abs 2 Satz 1: Nur einzelne Klassen dürfen betroffen sein, wenn der Grund nur mit der Eigenart des Lenkens dieser Klasse zusammenhängt. `ja`: zulässig (‚kann‘), `nein`: nicht.
    * @key 10012723/p24/abs2/satz1 -/
def nurEinzelneKlassenZulaessig (tag : Datum) (grundNurEigenart : Wertung) : Wertung :=
  AustrianLawLean.FSG.Stichtag.seit stand2013 tag grundNurEigenart

/-- Die Klassen C, C1, CE, C1E, D, D1, DE, D1E. -/
def schwereKlassen : List Klasse := [.C, .C1, .CE, .C1E, .D, .D1, .DE, .D1E]

/-- Abs 2 Satz 3: Was eine Entziehung dieser Klassen mit sich zieht. B zieht alle schweren Klassen nach sich; eine schwere Klasse zieht die übrigen schweren nach sich, nicht B.
    * @key 10012723/p24/abs2/satz3 -/
def mitentzogen (entzogen : List Klasse) : List Klasse :=
  if entzogen.contains .B || entzogen.any (schwereKlassen.contains ·) then
    entzogen ++ schwereKlassen.filter (fun k => !entzogen.contains k)
  else entzogen

theorem fsg_mitentzogen_faelle :
    mitentzogen [.B] = [.B, .C, .C1, .CE, .C1E, .D, .D1, .DE, .D1E] ∧ mitentzogen [.C] = [.C, .C1, .CE, .C1E, .D, .D1, .DE, .D1E] ∧
    mitentzogen [.D1E] = [.D1E, .C, .C1, .CE, .C1E, .D, .D1, .DE] ∧ (mitentzogen [.D]).contains .B = false ∧ mitentzogen [.A] = [.A] ∧
    nurEinzelneKlassenZulaessig ⟨2026, 1, 1⟩ .ja = .ja ∧ nurEinzelneKlassenZulaessig ⟨2026, 1, 1⟩ .nein = .nein := by
  decide

/-- Abs 2 Satz 2: Eingetragen wird die Entziehung einzelner Klassen, wenn noch eine Lenkberechtigung aufrecht bleibt.
    * @key 10012723/p24/abs2/satz2 -/
def eintragungNoetig (besitz entzogen : List Klasse) : Bool :=
  !entzogen.isEmpty && besitz.any (fun k => !entzogen.contains k)

theorem fsg_eintragung : eintragungNoetig [.A, .B] [.A] = true ∧ eintragungNoetig [.B] [.B] = false ∧ eintragungNoetig [.B] [] = false := by decide

/-! ## Abs 3: Nachschulung, Coaching, Gutachten -/

/-- Die Übertretung, die zur Entziehung oder Einschränkung führt. -/
inductive Delikt where
  /-- § 7 Abs 3 Z 3 (etwa Drängeln, Rennen, Überholen bei besonders gefährlichen Verhältnissen). -/
  | z3
  /-- § 7 Abs 3 Z 4 (erheblich zu schnell). -/
  | z4
  /-- § 99 Abs 1 StVO (ab 1,6 Promille, Verweigerung des Tests). -/
  | stvo1
  /-- § 99 Abs 1a StVO (1,2 bis unter 1,6 Promille). -/
  | stvo1a
  /-- § 99 Abs 1b StVO (0,8 bis unter 1,2 Promille, Suchtgift). -/
  | stvo1b
  | sonst
  deriving DecidableEq, Repr

structure Vorfall where
  delikt : Delikt
  begehung : Datum

structure Anlass where
  delikt : Delikt
  begehung : Datum
  /-- Die Entziehung erfolgt in der Probezeit (§ 4). -/
  entziehungInProbezeit : Bool
  /-- Der Betroffene ist Probeführerscheinbesitzer. -/
  probefuehrerschein : Bool
  /-- Frühere Übertretungen mit dem Tag ihrer Begehung. -/
  fruehere : List Vorfall

/-- Ist die frühere Übertretung höchstens `jahre` vor der neuen begangen worden? -/
def innerhalb (jahre : Nat) (neu : Datum) (v : Vorfall) : Bool := v.begehung.lt neu && neu.le (v.begehung.plusJahre jahre)

/-- § 24 Abs 3 mit § 41 Abs 14: Zählt die frühere Übertretung für den Vierjahreszeitraum? Vor dem 1. September 2021 begangene Z-4-Übertretungen zählen nur zwei Jahre (Satz 2, Lesart); bei Z-3-Übertretungen vor diesem Tag ist `offen`. -/
def vorfallVierJahre (neu : Datum) (v : Vorfall) : Wertung :=
  if !innerhalb 4 neu v then .nein
  else if v.begehung.lt stand2021 then
    (if v.delikt = .z4 then Wertung.ofBool (innerhalb 2 neu v) else .offen)
  else .ja

def gibtVierJahre (d : Delikt) (a : Anlass) : Wertung :=
  let w := (a.fruehere.filter (fun v => v.delikt == d)).map (vorfallVierJahre a.begehung)
  if w.contains .ja then .ja else if w.contains .offen then .offen else .nein

/-- Eine Übertretung nach § 99 Abs 1, 1a oder 1b innerhalb von fünf Jahren davor. -/
def alkoholInFuenfJahren (a : Anlass) : Bool :=
  a.fruehere.any fun v => (v.delikt == .stvo1 || v.delikt == .stvo1a || v.delikt == .stvo1b) && innerhalb 5 a.begehung v

def fruehereGleicheArt (a : Anlass) : Bool := a.fruehere.any fun v => v.delikt == a.delikt && v.begehung.lt a.begehung

/-- Ist eine Nachschulung anzuordnen? Gilt unbeschadet des Abs 3a: Bei Alkoholabhängigkeit ist davon abzusehen (`abzusehen`). Pflichtfälle: Probezeit-Entziehung, Z 3, zweite Z 4 binnen vier Jahren, § 99 Abs 1 oder 1a, sowie § 99 Abs 1b nach einem § 99-Alkoholdelikt binnen fünf Jahren (nicht beim Probeführerschein).
    `nein` heißt: kein Pflichtfall des Abs 3; die Behörde kann trotzdem eine begleitende Maßnahme anordnen. Vor dem 1. September 2021 begangene Übertretungen: `offen`.
    * @key 10012723/p24/abs3/satz2
    * @key 10012723/p24/abs3/z1
    * @key 10012723/p24/abs3/z1a
    * @key 10012723/p24/abs3/z2
    * @key 10012723/p24/abs3/z3
    * @key 10012723/p24/abs3/s1/satz1 -/
def nachschulungPflicht (a : Anlass) : Wertung :=
  if a.begehung.lt stand2021 then .offen
  else if a.entziehungInProbezeit then .ja
  else match a.delikt with
    | .z3 | .stvo1 | .stvo1a => .ja
    | .z4 => gibtVierJahre .z4 a
    | .stvo1b => Wertung.ofBool (!a.probefuehrerschein && alkoholInFuenfJahren a)
    | .sonst => .nein

/-- Ist ein Verkehrscoaching anzuordnen? Gilt unbeschadet des Abs 3a (`abzusehen`). Nur beim ersten § 99 Abs 1b, nicht beim Probeführerschein. Liegt eine frühere gleichartige Übertretung länger als fünf Jahre zurück, ist `offen` (§ 26 Abs 5 gilt nur für § 26).
    * @key 10012723/p24/abs3/s1/satz1 -/
def coachingPflicht (a : Anlass) : Wertung :=
  if a.begehung.lt stand2021 then .offen
  else if a.delikt ≠ .stvo1b then .nein
  else if a.probefuehrerschein then .nein
  else if alkoholInFuenfJahren a then .nein
  else if fruehereGleicheArt a then .offen
  else .ja

/-- Gilt unbeschadet des Abs 3a (`abzusehen`). Sind zusätzlich ein Gutachten eines Amtsarztes über die Gesundheit und eine verkehrspsychologische Stellungnahme anzuordnen? Bei zweiter oder weiterer Z-3-Übertretung binnen vier Jahren oder (auch erstmals) § 99 Abs 1.
    * @key 10012723/p24/abs3/s1/satz3 -/
def gutachtenUndStellungnahmePflicht (a : Anlass) : Wertung :=
  if a.begehung.lt stand2021 then .offen
  else match a.delikt with
    | .stvo1 => .ja
    | .z3 => gibtVierJahre .z3 a
    | _ => .nein

private def fall (d : Delikt) (fruehere : List Vorfall) (probe inProbe : Bool := false) : Anlass := ⟨d, ⟨2026, 9, 1⟩, inProbe, probe, fruehere⟩

theorem fsg_nachschulung_faelle :
    nachschulungPflicht (fall .z3 []) = .ja ∧ nachschulungPflicht (fall .stvo1 []) = .ja ∧ nachschulungPflicht (fall .stvo1a []) = .ja ∧
    nachschulungPflicht (fall .z4 []) = .nein ∧ nachschulungPflicht (fall .z4 [⟨.z4, ⟨2022, 9, 1⟩⟩]) = .ja ∧ nachschulungPflicht (fall .z4 [⟨.z4, ⟨2022, 8, 31⟩⟩]) = .nein ∧
    nachschulungPflicht (fall .z4 [⟨.z4, ⟨2025, 1, 1⟩⟩, ⟨.z3, ⟨2025, 1, 1⟩⟩]) = .ja ∧ nachschulungPflicht (fall .z4 [⟨.z4, ⟨2026, 9, 1⟩⟩]) = .nein ∧
    nachschulungPflicht (fall .sonst [] false true) = .ja ∧ nachschulungPflicht (fall .sonst []) = .nein ∧
    nachschulungPflicht (fall .stvo1b [] false false) = .nein ∧ nachschulungPflicht (fall .stvo1b [⟨.stvo1a, ⟨2021, 9, 1⟩⟩]) = .ja ∧
    nachschulungPflicht (fall .stvo1b [⟨.stvo1a, ⟨2021, 8, 31⟩⟩]) = .nein ∧ nachschulungPflicht (fall .stvo1b [⟨.stvo1a, ⟨2025, 1, 1⟩⟩] true false) = .nein ∧
    nachschulungPflicht { fall .z3 [] with begehung := ⟨2021, 8, 31⟩ } = .offen := by
  decide +kernel

theorem fsg_vorfall_vor_2021 :
    nachschulungPflicht { fall .z4 [⟨.z4, ⟨2021, 1, 1⟩⟩] with begehung := ⟨2022, 1, 1⟩ } = .ja ∧
    nachschulungPflicht { fall .z4 [⟨.z4, ⟨2021, 1, 1⟩⟩] with begehung := ⟨2023, 1, 2⟩ } = .nein ∧
    nachschulungPflicht { fall .z4 [⟨.z4, ⟨2021, 1, 1⟩⟩] with begehung := ⟨2025, 1, 2⟩ } = .nein ∧
    gutachtenUndStellungnahmePflicht { fall .z3 [⟨.z3, ⟨2020, 1, 1⟩⟩] with begehung := ⟨2022, 1, 1⟩ } = .offen ∧
    gutachtenUndStellungnahmePflicht { fall .z3 [⟨.z3, ⟨2021, 8, 31⟩⟩] with begehung := ⟨2022, 1, 1⟩ } = .offen ∧
    gutachtenUndStellungnahmePflicht { fall .z3 [⟨.z3, ⟨2021, 9, 1⟩⟩] with begehung := ⟨2022, 1, 1⟩ } = .ja ∧
    nachschulungPflicht { fall .z4 [⟨.z4, ⟨2021, 8, 31⟩⟩] with begehung := ⟨2023, 8, 31⟩ } = .ja ∧
    nachschulungPflicht { fall .z4 [⟨.z4, ⟨2021, 8, 31⟩⟩] with begehung := ⟨2023, 9, 1⟩ } = .nein := by
  decide +kernel

theorem fsg_coaching_statt_nachschulung :
    coachingPflicht (fall .stvo1b []) = .ja ∧ nachschulungPflicht (fall .stvo1b []) = .nein ∧
    coachingPflicht (fall .stvo1b [⟨.stvo1b, ⟨2024, 1, 1⟩⟩]) = .nein ∧ nachschulungPflicht (fall .stvo1b [⟨.stvo1b, ⟨2024, 1, 1⟩⟩]) = .ja ∧
    coachingPflicht (fall .stvo1b [⟨.stvo1b, ⟨2015, 1, 1⟩⟩]) = .offen ∧ coachingPflicht (fall .stvo1b [] true) = .nein ∧
    coachingPflicht (fall .stvo1a []) = .nein ∧ coachingPflicht { fall .stvo1b [] with begehung := ⟨2021, 8, 31⟩ } = .offen := by
  decide +kernel

theorem fsg_gutachten_faelle :
    gutachtenUndStellungnahmePflicht (fall .stvo1 []) = .ja ∧ gutachtenUndStellungnahmePflicht (fall .stvo1a []) = .nein ∧
    gutachtenUndStellungnahmePflicht (fall .z3 []) = .nein ∧ gutachtenUndStellungnahmePflicht (fall .z3 [⟨.z3, ⟨2023, 1, 1⟩⟩]) = .ja ∧
    gutachtenUndStellungnahmePflicht (fall .z3 [⟨.z3, ⟨2022, 8, 31⟩⟩]) = .nein ∧ gutachtenUndStellungnahmePflicht (fall .z4 [⟨.z4, ⟨2025, 1, 1⟩⟩]) = .nein ∧
    gutachtenUndStellungnahmePflicht { fall .stvo1 [] with begehung := ⟨2021, 8, 31⟩ } = .offen := by
  decide +kernel

/-- Abs 3 Schlussteil (‚Anordnung … entweder im Bescheid … oder in einem gesonderten Bescheid zugleich mit dem Entziehungsbescheid‘).
    * @key 10012723/p24/abs3/s1/satz8 -/
def anordnungFormgerecht (imEntziehungsbescheid gesondertZugleich : Bool) : Bool := imEntziehungsbescheid || gesondertZugleich

theorem fsg_anordnung : anordnungFormgerecht false false = false ∧ anordnungFormgerecht true false = true ∧ anordnungFormgerecht false true = true := by decide

/-! ## Folgen, wenn die Anordnung nicht befolgt wird -/

/-- Läuft die Entziehung noch? Nach der festgesetzten Dauer ja, solange eine Anordnung (Gutachtenbefunde, Mitarbeit) nicht befolgt ist. `angeordnet = false`: Es wurde nichts angeordnet, dann endet sie mit der festgesetzten Dauer.
    * @key 10012723/p24/abs3/s1/satz4 -/
def laeuftNoch (angeordnet : Bool) (festgesetztesEnde : Datum) (befolgtAm : Option Datum) (tag : Datum) : Bool :=
  tag.lt festgesetztesEnde || (angeordnet && match befolgtAm with | none => true | some b => tag.lt b)

theorem fsg_dauer_endet_nicht_vor_befolgung :
    laeuftNoch true ⟨2026, 3, 1⟩ none ⟨2030, 1, 1⟩ = true ∧ laeuftNoch true ⟨2026, 3, 1⟩ (some ⟨2026, 1, 1⟩) ⟨2026, 2, 28⟩ = true ∧
    laeuftNoch true ⟨2026, 3, 1⟩ (some ⟨2026, 1, 1⟩) ⟨2026, 3, 1⟩ = false ∧ laeuftNoch true ⟨2026, 3, 1⟩ (some ⟨2026, 6, 1⟩) ⟨2026, 5, 31⟩ = true ∧
    laeuftNoch true ⟨2026, 3, 1⟩ (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = false ∧ laeuftNoch false ⟨2026, 3, 1⟩ none ⟨2030, 1, 1⟩ = false ∧
    laeuftNoch false ⟨2026, 3, 1⟩ none ⟨2026, 2, 28⟩ = true := by
  decide

/-- Anordnungen, deren Nichtbefolgung zum Entzug bis zur Befolgung führt. -/
inductive Anordnung where
  /-- Nachschulung eines Probeführerscheinbesitzers. -/
  | nachschulungProbe
  /-- Fehlende Stufe nach § 4c Abs 2; betrifft die Klasse dieser Stufe. -/
  | stufe (klasse : Klasse)
  /-- Verkehrscoaching innerhalb der gesetzten Frist. -/
  | coaching
  /-- § 24 Abs 4: rechtskräftiger Aufforderungsbescheid (Untersuchung, Befunde oder neue Fahrprüfung). -/
  | aufforderung (rechtskraeftig : Bool)
  /-- § 30b Abs 5: besondere Maßnahme des Vormerksystems. -/
  | besondereMassnahme30b
  deriving DecidableEq, Repr

/-- Ist zu entziehen? Ja, wenn die Anordnung nicht befolgt wurde und die Frist abgelaufen ist; bei Nachschulung (Probeführerschein), fehlender Stufe und besonderer Maßnahme (§ 30b Abs 5) auch, wenn die Mitarbeit unterlassen wurde. Bei der Aufforderung nur, wenn der Bescheid rechtskräftig ist. Die Antwort gilt bis zur Befolgung.
    * @key 10012723/p24/abs3/s1/satz5
    * @key 10012723/p24/abs3/s1/satz6
    * @key 10012723/p24/abs3/s1/satz9
    * @key 10012723/p24/abs3/s1/satz10
    * @key 10012723/p24/abs4/satz3
    * @key 10012723/p30b/abs5 -/
def entziehenBisBefolgung (a : Anordnung) (fristAbgelaufen mitarbeitUnterlassen befolgt : Bool) : Bool :=
  !befolgt && match a with
  | .nachschulungProbe => fristAbgelaufen || mitarbeitUnterlassen
  | .stufe _ => fristAbgelaufen || mitarbeitUnterlassen
  | .coaching => fristAbgelaufen
  | .aufforderung r => r && fristAbgelaufen
  | .besondereMassnahme30b => fristAbgelaufen || mitarbeitUnterlassen

theorem fsg_entziehen_bis_befolgung :
    entziehenBisBefolgung .coaching true false false = true ∧ entziehenBisBefolgung .coaching false true false = false ∧ entziehenBisBefolgung .coaching true false true = false ∧
    entziehenBisBefolgung .nachschulungProbe true false false = true ∧ entziehenBisBefolgung .nachschulungProbe false true false = true ∧
    entziehenBisBefolgung .nachschulungProbe false false false = false ∧ entziehenBisBefolgung .nachschulungProbe false true true = false ∧
    entziehenBisBefolgung (.aufforderung false) true false false = false ∧ entziehenBisBefolgung (.aufforderung true) true false false = true ∧
    entziehenBisBefolgung (.aufforderung true) false true false = false ∧ entziehenBisBefolgung (.stufe .B) true false false = true ∧
    entziehenBisBefolgung (.stufe .B) false true false = true ∧ entziehenBisBefolgung (.stufe .B) false false false = false ∧
    entziehenBisBefolgung .besondereMassnahme30b false true false = true ∧ entziehenBisBefolgung .besondereMassnahme30b true false false = true ∧
    entziehenBisBefolgung .besondereMassnahme30b true true true = false ∧ entziehenBisBefolgung .besondereMassnahme30b false false false = false := by
  decide

/-- Abs 3 Schlussteil Satz 7 (nach Satz 6): Entzogen wird die Klasse der Stufe; trifft das B, gehen die schweren Klassen mit.
    * @key 10012723/p24/abs3/s1/satz6
    * @key 10012723/p24/abs3/s1/satz7 -/
def klassenBeiFehlenderStufe (k : Klasse) : List Klasse := if k = .B then mitentzogen [k] else [k]

theorem fsg_fehlende_stufe_klassen :
    klassenBeiFehlenderStufe .B = [.B, .C, .C1, .CE, .C1E, .D, .D1, .DE, .D1E] ∧ klassenBeiFehlenderStufe .A1 = [.A1] ∧ klassenBeiFehlenderStufe .C = [.C] := by
  decide

/-! ## Abs 3a: Alkoholabhängigkeit -/

/-- Abs 3a Satz 1: Stellt sich Alkoholabhängigkeit heraus, werden die noch nicht durchgeführten Untersuchungen und Maßnahmen nicht angeordnet oder absolviert.
    `ja` = abzusehen.
    * @key 10012723/p24/abs3a/satz1 -/
def abzusehen (tag : Datum) (alkoholabhaengig : Wertung) : Wertung := AustrianLawLean.FSG.Stichtag.seit stand2009 tag alkoholabhaengig

/-- Abs 3a Satz 2 und 3: Vor der Ausfolgung oder Wiedererteilung sind alle angeordneten Maßnahmen und auch die, von denen abgesehen wurde, zu absolvieren.
    * @key 10012723/p24/abs3a/satz2
    * @key 10012723/p24/abs3a/satz3 -/
def vorRueckgabeErfuellt (angeordneteErledigt abgeseheneNachgeholt : Bool) : Bool := angeordneteErledigt && abgeseheneNachgeholt

theorem fsg_abhaengigkeit :
    abzusehen ⟨2026, 1, 1⟩ .ja = .ja ∧ abzusehen ⟨2009, 8, 31⟩ .ja = .offen ∧ vorRueckgabeErfuellt true false = false ∧ vorRueckgabeErfuellt false true = false ∧
    vorRueckgabeErfuellt true true = true := by
  decide

/-! ## Abs 4: Bedenken -/

structure Gutachtenpflicht where
  /-- Gutachten eines Amtsarztes nach § 8. -/
  gesundheit : Bool
  /-- Gutachten nach § 10 (fachliche Befähigung). -/
  befaehigung : Bool
  deriving DecidableEq, Repr

/-- Abs 4 Satz 1 und 2: Bei Bedenken an der gesundheitlichen Eignung oder an der fachlichen Befähigung ist ein Gutachten einzuholen; entzogen oder eingeschränkt wird erst danach ‚gegebenenfalls‘.
    * @key 10012723/p24/abs4/satz1
    * @key 10012723/p24/abs4/satz2 -/
def gutachtenBeiBedenken (bedenkenGesundheit bedenkenBefaehigung : Bool) : Gutachtenpflicht := ⟨bedenkenGesundheit, bedenkenBefaehigung⟩

theorem fsg_bedenken : (gutachtenBeiBedenken true false).gesundheit = true ∧ (gutachtenBeiBedenken true false).befaehigung = false ∧
    (gutachtenBeiBedenken false true).befaehigung = true := by decide

/-! ## Abs 6: Coaching-Stelle -/

/-- Abs 6 Satz 1: Nach erfolgloser Aufforderung ist die Durchführung bis zur Behebung, mindestens aber einen Monat, zu untersagen. Liefert das Ende des Verbots.
    * @key 10012723/p24/abs6/satz1 -/
def untersagungEnde (beginn behoben : Datum) : Datum := if behoben.lt (beginn.plusMonate 1) then beginn.plusMonate 1 else behoben

theorem fsg_untersagung :
    untersagungEnde ⟨2026, 1, 15⟩ ⟨2026, 1, 20⟩ = ⟨2026, 2, 15⟩ ∧ untersagungEnde ⟨2026, 1, 15⟩ ⟨2026, 3, 1⟩ = ⟨2026, 3, 1⟩ := by
  decide

/-- Die Grenztage: Am ersten Tag der gerechneten Fassung gibt es eine Antwort, am Tag davor nicht. -/
theorem fsg_massnahmen_stichtage :
    reaktion ⟨2013, 1, 19⟩ .nein .offen = .keine ∧ mopedauto ⟨2013, 1, 19⟩ [.B] .sonst = .verboten ∧
    mopedAbsehenZulaessig ⟨2013, 1, 19⟩ .ja true = .ja ∧ mopedAbsehenZulaessig ⟨2013, 1, 18⟩ .ja true = .offen ∧
    nurEinzelneKlassenZulaessig ⟨2013, 1, 19⟩ .ja = .ja ∧ nurEinzelneKlassenZulaessig ⟨2013, 1, 18⟩ .ja = .offen ∧
    abzusehen ⟨2009, 9, 1⟩ .ja = .ja ∧ abzusehen ⟨2009, 8, 31⟩ .ja = .offen ∧
    nachschulungPflicht { fall .z3 [] with begehung := ⟨2021, 9, 1⟩ } = .ja := by
  decide +kernel

theorem fsg_einspur_und_vorfaelle :
    mopedauto ⟨2026, 1, 1⟩ [.A1] .nurEinspurigGesundheit = .offen ∧
    nachschulungPflicht { fall .z4 [⟨.z4, ⟨2020, 10, 1⟩⟩] with begehung := ⟨2022, 6, 1⟩ } = .ja ∧
    nachschulungPflicht (fall .stvo1b [⟨.stvo1, ⟨2025, 1, 1⟩⟩]) = .ja ∧
    nachschulungPflicht (fall .stvo1b [⟨.sonst, ⟨2025, 1, 1⟩⟩]) = .nein ∧
    coachingPflicht (fall .stvo1b [⟨.sonst, ⟨2015, 1, 1⟩⟩]) = .ja := by
  decide +kernel

end AustrianLawLean.FSG.Massnahmen24
