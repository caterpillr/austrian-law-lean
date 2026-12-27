import AustrianLawLean.SchUG.Rueckwaertsfrist

/-!
# Suspendierung und Perspektivengespräch (§ 44 Abs 5 bis 9 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 44 (`NOR40273727`).

Seit 1. September 2026 steht die Suspendierung in § 44 (§ 82 Abs 29 Z 1). Davor stand sie in § 49 Abs 3. Den Ausschluss rechnet `SchUG.Ausschluss`.

* **Grund:** Gefahr in Verzug. Dafür braucht es einen Vorfall und die Gefahr, dass es weitergeht.
* **Dauer:** höchstens vier Wochen. Ist ein Ausschluss beantragt, kommen einmal bis zu zwei Wochen dazu.
* **Statt der Schule:** eine begleitende Maßnahme mit 8 bis 20 Stunden je ganzer Woche. Ort und Plan muss die Schulbehörde binnen vier Schultagen mitteilen.
* **Rechtsmittel:** Beschwerde binnen vier Wochen (`VwGVG.Beschwerde`). Sie hält die Suspendierung nicht auf.
* **Perspektivengespräch:** Pflicht, wenn jemand ab der 9. Schulstufe eine mittlere oder höhere Schule durch Abmeldung oder Ausschluss verlässt.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §44` und `SchUG 1986 §44` beim VwGH, `SchulunterrichtsG §44` beim VfGH, `SchUG §44` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen): beim BVwG ein Treffer, sonst keiner. Zur alten Fassung gehört die Suche nach § 49 (siehe `SchUG.Ausschluss`). Alle Entscheidungen hier betreffen die alte Fassung.

* **BVwG W129 2348825-1, 29. 9. 2026** (`ECLI:AT:BVWG:2026:W129.2348825.1.00`): Ob eine Suspendierung rechtmäßig war, richtet sich nach dem Gesetz im Zeitraum, für den sie galt. Für Tage vor 1. September 2026 bleibt es bei § 49 alt.
* **BVwG W129 2348293-1, 23. 10. 2026** (`ECLI:AT:BVWG:2026:W129.2348293.1.00`): »Die Suspendierung ist keine Strafe, sondern ein Sicherungsmittel.« Auf ein Verschulden kommt es nicht an, auch eine Krankheit schließt die Gefahr nicht aus.
* **BVwG W227 2344993-1, 30. 6. 2026** (`ECLI:AT:BVWG:2026:W227.2344993.1.00`): »Im Verfahren nach dem SchUG ist daher nur der Schüler selbst beschwerdelegitimiert.« Die Eltern erheben die Beschwerde in seinem Namen, nicht im eigenen.
* **VwGH 94/10/0061, 20. 6. 1994** (`ECLI:AT:VWGH:1994:1994100061.X01`): Nach einer Suspendierung beginnt kein neues Schuljahr. Eine Anzeige des häuslichen Unterrichts ist danach nicht wieder möglich.

## Zweifel

* **Andere Vorfälle (Abs 5):** Die Liste beginnt mit „insbesondere“. Ein anderer Vorfall kann also genügen, auch ein Angriff ohne Vorsatz. Das Ergebnis ist `offen`.
* **Beharrlich (Abs 5 Z 1 lit c):** Das Wort kann nur zur Verfolgung gehören oder auch zu Herabwürdigung und Verächtlichmachung. Eine einmalige Herabwürdigung ist `offen`.
* **Weniger als vier Tage (Abs 7):** Das Gesetz spricht hier von Tagen, bei der Mitteilung in Abs 8 von Schultagen. Sind es vier oder mehr Kalendertage, aber weniger als vier Schultage, ist die begleitende Maßnahme `offen`.
* **Vier Schultage (Abs 8):** Das Modell zählt ab dem Tag nach der Zustellung und nimmt Montag bis Freitag. Schulen mit Unterricht am Samstag haben mehr Schultage.
* **Nach einem Tag ohne Gefahr:** Die Suspendierung endet nicht von selbst, die Behörde muss sie aufheben.

## Nicht modelliert

* @nicht-modelliert 10009600/p44/abs1/satz1: Schulordnung, durch Verordnung.
* @nicht-modelliert 10009600/p44/abs1/satz2: Hausordnung; wer sie beschließt, steht in `SchUG.Schulpartner`.
* @nicht-modelliert 10009600/p44/abs1/satz3: Inhalt der Hausordnung.
* @nicht-modelliert 10009600/p44/abs1/satz4: Hausordnung einer Privatschule.
* @nicht-modelliert 10009600/p44/abs2: Abweichende Regeln im Vertrag mit einer Privatschule.
* @nicht-modelliert 10009600/p44/abs3: Inhalt der Schulordnung.
* @nicht-modelliert 10009600/p44/abs4: Inhalt des Kinderschutzkonzepts.
* @nicht-modelliert 10009600/p44/abs5/satz1: Zuständigkeit der Schulbehörde und Antrag der Schulleitung.
* @nicht-modelliert 10009600/p44/abs5/s1/satz2: Pflicht der Schulleitung, den Antrag sofort zu stellen und einen Ausschluss zu prüfen.
* @nicht-modelliert 10009600/p44/abs6/satz1: Suspendierung mit Bescheid.
* @nicht-modelliert 10009600/p44/abs6/satz2: Angabe der Mitwirkungspflichten der Eltern im Bescheid.
* @nicht-modelliert 10009600/p44/abs7/satz3: Ort der begleitenden Maßnahme.
* @nicht-modelliert 10009600/p44/abs7/satz4: Einzugsgebiet, durch Verordnung.
* @nicht-modelliert 10009600/p44/abs8/satz1: Pflicht zur Mitwirkung.
* @nicht-modelliert 10009600/p44/abs8/z2/lita: Was als psychosoziale Maßnahme zählt.
* @nicht-modelliert 10009600/p44/abs8/s1/satz1: Recht, sich über den Lehrstoff zu informieren.
* @nicht-modelliert 10009600/p44/abs8/s1/satz3: Gespräch, wenn die Eltern nicht mitwirken.
* @nicht-modelliert 10009600/p44/abs9/satz3: Wer das Perspektivengespräch führt.
* @nicht-modelliert 10009600/p44/abs9/satz4: Inhalt und Dokumentation des Gesprächs.
* @nicht-modelliert 10009600/p44/abs9/z1: Beratung über den weiteren Bildungsweg.
* @nicht-modelliert 10009600/p44/abs9/z2: Rückmeldung über die Schule.
* @nicht-modelliert 10009600/p44/abs9/s1/satz1: Zweiter Termin, wenn die Eltern fehlen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 44 Abs 5 bis 9 SchUG: Suspendierung (Grund, Dauer, Begleitung) und Perspektivengespräch | `suspendierung_gruende`, `hoechstens_sechs_wochen`, `foerderplan_grenzen`, `mitteilung_vier_schultage`, `perspektivengespraech_beispiele`

namespace AustrianLawLean.SchUG.Suspendierung

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-! ### Grund (Abs 5) -/

/-- Was vorgefallen ist. -/
inductive Vorfall where
  /-- Tätlicher Angriff auf Mitschüler, Lehrer oder andere in der Schule Tätige. -/
  | angriff (vorsaetzlich : Bool)
  /-- Drohung gegen sie. `geeignet`: Sie kann andere „in Furcht und Unruhe“ versetzen. -/
  | drohung (geeignet : Wertung)
  /-- Verfolgung einer solchen Person. -/
  | verfolgung (beharrlich : Bool)
  /-- Herabwürdigung oder Verächtlichmachung einer solchen Person. -/
  | herabwuerdigung (beharrlich : Bool)
  /-- Schaden an ihrem Eigentum. -/
  | fremdesEigentum (vorsaetzlich : Bool)
  /-- Beschädigung von Schuleigentum. -/
  | schuleigentum (vorsaetzlich : Bool)
  /-- Etwas anderes. -/
  | anderer
  deriving DecidableEq, Repr

/-- Abs 5 Satz 2: Steht der Vorfall auf der Liste? Sonst ist es `offen`, weil die Liste nur Beispiele nennt.
    * @key 10009600/p44/abs5/z1
    * @key 10009600/p44/abs5/z2 -/
def aufDerListe : Vorfall → Wertung
  | .angriff v | .verfolgung v | .herabwuerdigung v | .fremdesEigentum v | .schuleigentum v => if v then .ja else .offen
  | .drohung geeignet => if geeignet = .ja then .ja else .offen
  | .anderer => .offen

/-- Abs 5 Satz 2: Liegt Gefahr in Verzug vor? Es braucht einen solchen Vorfall, und vom Schüler muss weiterhin eine unmittelbare Gefährdung ausgehen.
    * @key 10009600/p44/abs5/satz2
    * @key 10009600/p44/abs5/s1/satz1 -/
def gefahrInVerzug (v : Vorfall) (weiterhinGefaehrdung : Wertung) : Wertung := und (aufDerListe v) weiterhinGefaehrdung

/-! ### Dauer (Abs 6) -/

/-- Abs 6 Satz 3 und 4: Hält die Suspendierung die Höchstdauer ein? `tage`: die zuerst festgelegte Dauer in Kalendertagen. `verlaengerungen`: die Dauer jeder Verlängerung.
    * @key 10009600/p44/abs6/satz3
    * @key 10009600/p44/abs6/satz4 -/
def dauerErlaubt (tage : Nat) (verlaengerungen : List Nat) (ausschlussBeantragt : Bool) : Bool :=
  decide (tage ≤ 28) &&
    match verlaengerungen with
    | [] => true
    | [v] => ausschlussBeantragt && decide (v ≤ 14)
    | _ => false

/-- Abs 6 Satz 3 und 4: Der letzte mögliche Tag einer Suspendierung, die am Tag `erster` beginnt.
    * @key 10009600/p44/abs6/satz3
    * @key 10009600/p44/abs6/satz4 -/
def letzterTag (erster : Datum) (ausschlussBeantragt : Bool) : Datum :=
  Datum.ofTag (erster.toTag + (if ausschlussBeantragt then 42 else 28) - 1)

/-- Abs 6 Satz 5: Muss die Behörde die Suspendierung sofort aufheben? Ja, sobald keine Gefährdung mehr besteht.
    * @key 10009600/p44/abs6/satz5 -/
def aufzuheben (gefaehrdung : Wertung) : Wertung := nicht gefaehrdung

/-- Was der Schüler gegen die Suspendierung getan hat. -/
inductive Stand where
  | keinRechtsmittel
  | rechtsmittelOffen
  /-- Die Suspendierung ist aufgehoben. -/
  | aufgehoben
  deriving DecidableEq, Repr

/-- Abs 6 Satz 6, Abs 7 Satz 1: Darf der Schüler am Tag `tag` in die Schule? `letzter`: der letzte Tag der Suspendierung. Ein Rechtsmittel allein ändert nichts.
    * @key 10009600/p44/abs6/satz6
    * @key 10009600/p44/abs7/satz1 -/
def darfInDieSchule (s : Stand) (letzter tag : Datum) : Bool := s == .aufgehoben || Datum.lt letzter tag

/-! ### Begleitung (Abs 7 und 8) -/

/-- Abs 7 Satz 1 und 2: Muss der Schüler statt der Schule eine begleitende Maßnahme besuchen? `tage` und `schultage`: die Dauer der Suspendierung. `foerderbedarfWirdGeprueft`: Wegen desselben Vorfalls läuft ein Verfahren zum sonderpädagogischen Förderbedarf.
    * @key 10009600/p44/abs7/satz1
    * @key 10009600/p44/abs7/satz2 -/
def begleitung (tage schultage : Nat) (foerderbedarfWirdGeprueft : Bool) : Wertung :=
  if foerderbedarfWirdGeprueft || tage < 4 then .nein else if 4 ≤ schultage then .ja else .offen

/-- Der Förderplan für eine ganze Woche, in Stunden. -/
structure Foerderplan where
  /-- Psychosoziale und vergleichbare Maßnahmen. -/
  psychosozial : Nat
  /-- Unterricht ohne Noten. -/
  unterricht : Nat
  deriving DecidableEq, Repr

/-- Abs 8 Z 2: Hält der Plan die Grenzen ein? Zusammen 8 bis 20 Stunden, davon höchstens so viel Unterricht wie psychosoziale Maßnahmen.
    * @key 10009600/p44/abs8/z2/satz1
    * @key 10009600/p44/abs8/z2/litb -/
def Foerderplan.erlaubt (p : Foerderplan) : Bool :=
  decide (8 ≤ p.psychosozial + p.unterricht ∧ p.psychosozial + p.unterricht ≤ 20 ∧ p.unterricht ≤ p.psychosozial)

/-- Ist an diesem Tag Schule? `frei`: Ferien, Feiertage und andere schulfreie Tage. -/
def schultag (frei : Datum → Bool) (d : Datum) : Bool := decide (d.wochentag < 5) && !frei d

/-- Abs 8 Satz 2: Bis zu welchem Tag muss die Schulbehörde Ort und Förderplan mitteilen? Am vierten Schultag nach der Zustellung des Bescheides. `none`: In den nächsten hundert Tagen gibt es keine vier Schultage.
    * @key 10009600/p44/abs8/satz2
    * @key 10009600/p44/abs8/z1 -/
def mitteilungBis (frei : Datum → Bool) (zustellung : Datum) : Option Datum :=
  (((List.range 100).map fun i => Datum.ofTag (zustellung.toTag + 1 + i)).filter (schultag frei))[3]?

/-- Abs 8 Schlussteil Satz 2: Bekommt der Schüler am Ende des Unterrichtsjahres eine Feststellungsprüfung? `beurteilbar`: Es gibt trotz der Suspendierung genug für eine Note.
    * @key 10009600/p44/abs8/s1/satz2 -/
def feststellungspruefung (beurteilbar fehlendeNoteWegenSuspendierung : Bool) : Wertung :=
  if beurteilbar then .nein else if fehlendeNoteWegenSuspendierung then .ja else .offen

/-! ### Perspektivengespräch (Abs 9) -/

/-- Wie der Schulbesuch vorzeitig endet (§ 33 Abs 2). -/
inductive Ende where
  /-- Schriftliche Abmeldung (lit a). -/
  | abmeldung
  /-- Rechtskräftiger Ausschluss (lit e). -/
  | ausschluss
  /-- Ein anderer Grund des § 33 Abs 2, etwa die Höchstdauer. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- Ob es das Gespräch geben muss. -/
inductive Gespraech where
  | pflicht
  /-- Es kann geführt werden. -/
  | moeglich
  deriving DecidableEq, Repr

/-- Abs 9 Satz 1 und Schlussteil Satz 2: Ist das Perspektivengespräch Pflicht?
    * @key 10009600/p44/abs9/satz1
    * @key 10009600/p44/abs9/s1/satz2 -/
def perspektivengespraech (mittlereOderHoehereSchule : Bool) (schulstufe : Nat) (e : Ende) : Gespraech :=
  if mittlereOderHoehereSchule && decide (9 ≤ schulstufe) && e != .andererGrund then .pflicht else .moeglich

/-- Abs 9 Satz 2: Muss auch ein Elternteil zu diesem Gespräch kommen? Nur bei einem Pflichtgespräch und nur bei Minderjährigen.
    * @key 10009600/p44/abs9/satz2 -/
def elternteilMussKommen (g : Gespraech) (minderjaehrig : Bool) : Bool := g == .pflicht && minderjaehrig

/-! ### Sätze -/

/-- **Gründe:** Ein vorsätzlicher Angriff genügt, wenn die Gefahr andauert. Ohne andauernde Gefahr gibt es keine Suspendierung, auch nicht nach einem Angriff. Ohne Vorsatz ist es offen. -/
theorem suspendierung_gruende :
    gefahrInVerzug (.angriff true) .ja = .ja ∧ gefahrInVerzug (.angriff true) .nein = .nein ∧ gefahrInVerzug (.angriff false) .ja = .offen ∧
    gefahrInVerzug (.drohung .ja) .ja = .ja ∧ gefahrInVerzug (.drohung .nein) .ja = .offen ∧ gefahrInVerzug (.verfolgung true) .ja = .ja ∧
    gefahrInVerzug (.herabwuerdigung true) .ja = .ja ∧ gefahrInVerzug (.herabwuerdigung false) .ja = .offen ∧ gefahrInVerzug (.fremdesEigentum true) .ja = .ja ∧
    gefahrInVerzug (.schuleigentum true) .ja = .ja ∧ gefahrInVerzug .anderer .ja = .offen := by decide

/-- **Kein Vorfall genügt allein:** Geht vom Schüler keine Gefährdung mehr aus, ist jede Suspendierung unzulässig und aufzuheben. -/
theorem ohne_gefaehrdung_keine_suspendierung (v : Vorfall) : gefahrInVerzug v .nein = .nein ∧ aufzuheben .nein = .ja ∧ aufzuheben .ja = .nein := by
  refine ⟨?_, by decide, by decide⟩
  unfold gefahrInVerzug
  cases aufDerListe v <;> rfl

/-- **Vier Wochen, höchstens sechs:** Vier Wochen sind die Grenze. Zwei weitere gibt es nur einmal und nur, wenn der Ausschluss beantragt ist. -/
theorem hoechstens_sechs_wochen :
    dauerErlaubt 28 [] false = true ∧ dauerErlaubt 29 [] true = false ∧ dauerErlaubt 28 [14] true = true ∧ dauerErlaubt 28 [15] true = false ∧
    dauerErlaubt 28 [14] false = false ∧ dauerErlaubt 28 [7, 7] true = false := by decide

/-- Jede erlaubte Dauer liegt bei höchstens 42 Tagen, ohne Antrag auf Ausschluss bei höchstens 28. -/
theorem suspendierung_dauer_grenze (tage : Nat) (vs : List Nat) (a : Bool) (h : dauerErlaubt tage vs a = true) : tage + vs.sum ≤ if a then 42 else 28 := by
  unfold dauerErlaubt at h
  match vs with
  | [] => cases a <;> simp at h ⊢ <;> omega
  | [v] => cases a <;> simp at h ⊢ <;> omega
  | _ :: _ :: _ => simp at h

/-- **Beispiel:** Beginnt die Suspendierung am Montag, 11. Jänner 2027, endet sie spätestens am Sonntag, 7. Februar, mit Verlängerung am 21. Februar. -/
theorem letzter_tag_beispiel :
    letzterTag ⟨2027, 1, 11⟩ false = ⟨2027, 2, 7⟩ ∧ letzterTag ⟨2027, 1, 11⟩ true = ⟨2027, 2, 21⟩ ∧
    darfInDieSchule .keinRechtsmittel ⟨2027, 2, 7⟩ ⟨2027, 2, 7⟩ = false ∧ darfInDieSchule .keinRechtsmittel ⟨2027, 2, 7⟩ ⟨2027, 2, 8⟩ = true := by decide +kernel

/-- **Ein Rechtsmittel hält die Suspendierung nicht auf.** Erst die Aufhebung oder das Ende öffnet die Schule wieder. -/
theorem rechtsmittel_ohne_aufschub (letzter tag : Datum) :
    darfInDieSchule .rechtsmittelOffen letzter tag = darfInDieSchule .keinRechtsmittel letzter tag ∧ darfInDieSchule .aufgehoben letzter tag = true := ⟨rfl, rfl⟩

/-- **Begleitung:** ab vier Schultagen. Bei drei Tagen nicht, von Donnerstag bis Montag ist es offen. -/
theorem suspendierung_begleitung :
    begleitung 14 10 false = .ja ∧ begleitung 4 4 false = .ja ∧ begleitung 3 3 false = .nein ∧ begleitung 5 3 false = .offen ∧ begleitung 14 10 true = .nein := by decide

/-- **Förderplan:** Zehn Stunden Unterricht in der Woche sind das Meiste, vier Stunden psychosoziale Maßnahmen das Wenigste. -/
theorem foerderplan_grenzen (p : Foerderplan) (h : p.erlaubt = true) : p.unterricht ≤ 10 ∧ 4 ≤ p.psychosozial := by
  simp only [Foerderplan.erlaubt, decide_eq_true_eq] at h
  omega

/-- Beide Grenzen werden erreicht, und jede der drei Bedingungen zählt. -/
theorem foerderplan_beispiele :
    Foerderplan.erlaubt ⟨10, 10⟩ = true ∧ Foerderplan.erlaubt ⟨4, 4⟩ = true ∧ Foerderplan.erlaubt ⟨20, 0⟩ = true ∧ Foerderplan.erlaubt ⟨7, 0⟩ = false ∧
    Foerderplan.erlaubt ⟨21, 0⟩ = false ∧ Foerderplan.erlaubt ⟨5, 6⟩ = false := by decide

/-- **Vier Schultage:** Wird der Bescheid am Donnerstag, 14. Jänner 2027, zugestellt, muss die Mitteilung bis Mittwoch, 20. Jänner, da sein. Vor den Weihnachtsferien (24. Dezember bis 6. Jänner) reicht die Frist ins neue Jahr. -/
theorem mitteilung_vier_schultage :
    mitteilungBis (fun _ => false) ⟨2027, 1, 14⟩ = some ⟨2027, 1, 20⟩ ∧
    mitteilungBis (fun d => Datum.le ⟨2026, 12, 24⟩ d && Datum.le d ⟨2027, 1, 6⟩) ⟨2026, 12, 21⟩ = some ⟨2027, 1, 8⟩ ∧
    mitteilungBis (fun _ => true) ⟨2027, 1, 14⟩ = none := by decide +kernel

/-- **Note nach einer Suspendierung:** Reicht es deshalb für keine Note, gibt es eine Feststellungsprüfung. -/
theorem feststellungspruefung_beispiele :
    feststellungspruefung false true = .ja ∧ feststellungspruefung true true = .nein ∧ feststellungspruefung false false = .offen := by decide

/-- **Perspektivengespräch:** Wer die 5. Klasse Gymnasium (9. Schulstufe) abbricht, muss hin, bei Minderjährigen auch ein Elternteil. In der 4. Klasse, an der Polytechnischen Schule oder nach Ablauf der Höchstdauer ist das Gespräch nur möglich. -/
theorem perspektivengespraech_beispiele :
    perspektivengespraech true 9 .abmeldung = .pflicht ∧ perspektivengespraech true 12 .ausschluss = .pflicht ∧ perspektivengespraech true 8 .abmeldung = .moeglich ∧
    perspektivengespraech false 9 .abmeldung = .moeglich ∧ perspektivengespraech true 10 .andererGrund = .moeglich ∧
    elternteilMussKommen .pflicht true = true ∧ elternteilMussKommen .pflicht false = false ∧ elternteilMussKommen .moeglich true = false := by decide

end AustrianLawLean.SchUG.Suspendierung
