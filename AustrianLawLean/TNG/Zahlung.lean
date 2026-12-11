import AustrianLawLean.TNG.Ruecktritt

/-!
# Teilzeitnutzungsgesetz 2011: Anzahlungsverbot, Ratenzahlungsplan, Kündigung und Strafen

Quelle: RIS, Teilzeitnutzungsgesetz 2011 (TNG 2011), BGBl. I Nr. 8/2011, Gesetzesnummer 20007145, Fassung vom
11. Dezember 2026, CC BY 4.0. Die zitierten Bestimmungen gelten unverändert seit 23. Februar 2011.

**§ 12 TNG 2011** (NOR40126625): Abs 1: „Bei Teilzeitnutzungs-, Nutzungsvergünstigungs- und Tauschsystemverträgen werden
mit dem Verbraucher vereinbarte Gegenleistungen (zum Beispiel Anzahlungen, Sicherheitsleistungen, Sperrbeträge auf
Konten) vor Ablauf der Rücktrittsfrist (§§ 8, 9) nicht fällig; der Unternehmer darf sie vor Fälligkeit weder fordern noch
annehmen. Ebenso dürfen entgeltwirksame Erklärungen, wie zum Beispiel ausdrückliche Schuldanerkenntnisse, in diesem
Zeitraum nicht verlangt werden.“ Abs 2: „Bei Vermittlungsverträgen werden mit dem Verbraucher vereinbarte
Gegenleistungen (zum Beispiel Anzahlungen, Sicherheitsleistungen, Sperrbeträge auf Konten) nicht fällig, solange die
Veräußerung oder der Erwerb nicht tatsächlich stattgefunden hat oder der Vermittlungsvertrag nicht anderweitig beendet
wird. Der Unternehmer darf die Gegenleistungen vor Fälligkeit weder fordern noch annehmen. […]“ Abs 3: „Der Verbraucher
kann alle Zahlungen und Leistungen, die vom Unternehmer entgegen Abs. 1 und 2 angenommen wurden, zurückfordern. Der
Unternehmer hat angenommene Beträge ab dem Zahlungstag mit einem Zinssatz von 6 vH über dem jeweils geltenden
Basiszinssatz zu verzinsen.“

**§ 15 TNG 2011** (NOR40126628): Abs 1: „Der Verbraucher hat bei Nutzungsvergünstigungsverträgen das Entgelt
entsprechend einem Ratenzahlungsplan zu leisten. Dabei ist das Gesamtentgelt in jährliche Ratenzahlungen gleicher Höhe
aufzuteilen.“ Abs 2: „Spätestens 14 Tage vor jedem Fälligkeitstermin hat der Unternehmer eine Zahlungsaufforderung in
Papierform oder auf einem anderen dauerhaften Datenträger an den Verbraucher zu übermitteln.“ Abs 3: „Der Unternehmer
darf das Entgelt nur auf Grundlage des Ratenzahlungsplans nach Abs. 1 und einer entsprechenden Zahlungsaufforderung nach
Abs. 2 fordern oder annehmen. § 12 Abs. 3 ist entsprechend anzuwenden.“

**§ 16 TNG 2011** (NOR40126629): „Ab Entrichtung der zweiten Ratenzahlung kann der Verbraucher den Vertrag ohne Rücksicht
auf die Vereinbarungen über die Vertragsdauer jeweils zum nächsten Fälligkeitstermin kündigen. Die Kündigung muss dem
Unternehmer spätestens innerhalb von 14 Tagen ab jenem Tag erklärt werden, an dem der Verbraucher die Aufforderung zur
Zahlung der nächsten Rate erhält.“

**§ 18 TNG 2011** (NOR40126631): Abs 1 nennt Verstöße gegen §§ 3 bis 7 (Z 5: „es entgegen § 6 Abs. 4 unterlässt, den
Verbraucher auf das Rücktrittsrecht, die Rücktrittsfrist und das Anzahlungsverbot aufmerksam zu machen,“) und droht
„eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 1 450 Euro zu bestrafen“ an. Abs 2: „Ein Unternehmer, der 1.
im Fall eines Rücktritts des Verbrauchers vom Vertrag entgegen § 11 Kosten oder Entgelte für erbrachte Leistungen
verlangt, 2. Zahlungen oder Leistungen entgegen § 12 Abs. 1 oder 2 vereinbart, fordert oder entgegennimmt, begeht,
sofern die Tat nicht den Tatbestand einer gerichtlich strafbaren Handlung erfüllt oder nach anderen
Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist, eine Verwaltungsübertretung und ist mit einer Geldstrafe
bis zu 7 260 Euro zu bestrafen.“

## Lesarten

* **Fälligkeit „vor Ablauf der Rücktrittsfrist“:** Der Unternehmer darf frühestens am Tag nach dem letzten Tag der Frist
  (siehe `TNG.Ruecktritt.fristende`) fordern oder annehmen. Geht das Fristende nach den Lesarten auseinander oder fällt
  es auf einen freien Tag (Verschiebung nach § 903 Satz 3 ABGB oder Art 5 des Fristenübereinkommens nicht entschieden, siehe `TNG.Ruecktritt.stand`), ist
  die Annahme in der Zwischenzeit offen.
* **„Spätestens 14 Tage vor jedem Fälligkeitstermin“:** Übermittlung am Tag `F - 14` ist noch rechtzeitig, am Tag `F - 13`
  nicht mehr. Ob es auf das Absenden oder den Zugang ankommt, sagt Abs 2 nicht („zu übermitteln“); das Modell nimmt den
  Tag, an dem der Verbraucher die Aufforderung erhält.
* **„Innerhalb von 14 Tagen ab jenem Tag“ (§ 16):** letzter Tag ist der Tag des Erhalts plus 14.
* **Kündigung nur beim Nutzungsvergünstigungsvertrag (§ 16):** § 16 nennt selbst keine Vertragsart; er steht im
  5. Abschnitt „Besondere Bestimmungen für Nutzungsvergünstigungsverträge“ und knüpft an die Ratenzahlung des § 15 an.
  Das Modell wendet ihn nur auf Nutzungsvergünstigungsverträge an (*Lesart*, `kuendigungsrechtNachTNG`). Dieselbe
  Einordnung trifft der OGH obiter (nicht entscheidungstragend) in 3 Ob 132/15f (Rz 2.7, zu einem Vertrag nach dem TNG 1997; siehe Abschnitt
  Rechtsprechung); eine Entscheidung zu einem Vertrag nach dem TNG 2011 gibt es dazu nicht.
* **Basiszinssatz:** Parameter in Basispunkten (kann negativ sein), kein RIS-Wert; die Beispielwerte sind erfunden.

## Rechtsprechung

Zu §§ 12, 15, 16 und 18 TNG 2011 nicht gefunden: Die Normabfrage zu § 12 TNG 2011 (OGH) und zu § 18 (VwGH) ergab keine
Entscheidung, das Suchwort „Nutzungsvergünstigungsvertrag“ ebenfalls nicht, und die Normabfrage „TNG“ (alle Paragraphen)
nur zwei Rechtssätze zum TNG 1997 (Abfragen siehe Kopf von `TNG/Begriffe.lean`). Zum Vorgängergesetz RS0115410: Das
TNG 1997 enthielt „nicht aber ein gesetzliches Kündigungsrecht, wie es § 15 KSchG vorsieht“ (`kuendigungsrecht_novelle`).
Zum TNG 2011 sagt der OGH in 3 Ob 132/15f (20. 1. 2016, ECLI:AT:OGH0002:2016:0030OB00132.15F.0120.000; der Fall selbst
fiel unter das TNG 1997) obiter, das TNG 1997 enthalte „ebenso wie das in Umsetzung der neuen
Time-Sharing-Richtlinie 2008/122/EG ergangene TNG 2011 - von hier nicht interessierenden Ausnahmen im TNG 2011 für
„Nutzungsvergünstigungsverträge“ abgesehen - keine Vorschriften über eine höchstzulässige Bindungsfrist des Erwerbers
von Teilzeitnutzungsrechten bzw über eine ihm einzuräumende Möglichkeit, ein auf bestimmte Zeit eingegangenes
Teilzeitnutzungsverhältnis nach Ablauf einer bestimmten Frist ohne Angabe von Gründen ordentlich aufkündigen zu
können“. Das stützt die Lesart, dass § 16 nur Nutzungsvergünstigungsverträge betrifft (Quelle, kein
Rechtsprechungssatz: obiter, keine Entscheidung zum TNG 2011).

## Befunde

* **Rücktritt oder Zahlung, nie beides (`ruecktritt_oder_zahlung`, *ausgewiesen*):** Bei Teilzeitnutzungs-,
  Nutzungsvergünstigungs- und Tauschsystemverträgen gilt an jedem Tag: Ist ein Rücktritt noch rechtzeitig, darf der
  Unternehmer nichts annehmen; darf er annehmen, ist der Rücktritt verspätet; ist der Rücktritt verspätet, darf er
  annehmen. Das gilt für alle Lagen und Tage, auch wenn ein fehlendes Rücktrittsformular die Frist auf ein Jahr und 14
  Tage verlängert. Im Modell folgt das aus der Bauart von `annahme` (beide hängen am selben Fristende), so wie § 12 Abs 1
  die Fälligkeit an den „Ablauf der Rücktrittsfrist (§§ 8, 9)“ knüpft.
* **Gleiche Raten auf den Cent gibt es nicht immer (`gleiche_raten_gdw_teilbar`):** Ein Ratenplan aus `n` gleich hohen
  Jahresraten über das Gesamtentgelt existiert genau dann, wenn `n` das Gesamtentgelt in Cent teilt. 1 000 € auf drei
  Jahre lassen sich nicht in gleiche Cent-Beträge teilen (`tausend_euro_drei_jahre`); § 15 Abs 1 sagt nicht, wie dann zu
  runden ist, das Modell antwortet `none`.
* **Aufforderung und Kündigung passen zusammen (`kuendigung_vor_faelligkeit`, *ausgewiesen*):** Hält der Unternehmer die 14 Tage des
  § 15 Abs 2 ein, endet die Kündigungsfrist des § 16 spätestens am Fälligkeitstermin (einschließlich), für alle Tage
  des Erhalts und der Fälligkeit. Kommt die
  Aufforderung zu spät, reicht sie darüber hinaus (`spaete_aufforderung`); dann darf der Unternehmer aber nach § 15 Abs 3
  ohnehin nicht fordern.
* **Zwei Jahresraten sind das Mindeste (`kuendigung_ab_zweiter_rate`):** Beim Nutzungsvergünstigungsvertrag kann der
  Verbraucher nach § 16 erst nach der zweiten Rate kündigen (null oder eine Rate: nein, zwei: ja).
* **Kündigungsrecht neu im TNG 2011 (`kuendigungsrecht_novelle`):** Nach RS0115410 kannte das TNG 1997 kein
  Kündigungsrecht; das TNG 2011 gibt eines, nach der Lesart oben nur beim Nutzungsvergünstigungsvertrag (für den § 19
  vor dem 23. Februar 2011 keines der beiden Gesetze anordnet).
* **Rückforderung (`rueckforderung_beispiele`):** Was entgegen § 12 angenommen wurde, ist nach § 12 Abs 3 ganz
  zurückzufordern; ist das Fristende offen, ist es auch die Rückforderung.
* **Strafrahmen (`strafrahmen_vergleich`):** Wer entgegen § 12 eine Anzahlung annimmt, riskiert bis 7 260 €, mehr als
  das Fünffache der 1 450 € für fehlende Informationen.

## Nicht modelliert

* Entgeltwirksame Erklärungen (§ 12 Abs 1 Satz 2) und der Zeitpunkt der „tatsächlichen“ Veräußerung (§ 12 Abs 2):
  Feststellungen.
* Die Zinsberechnung im Einzelnen (Tageszählung, Zinseszins): nur der Zinssatz.
* Die Subsidiarität in § 18 (gerichtlich strafbare Handlung, strengere Strafdrohung) und die Strafbemessung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TNG.Zahlung

open AustrianLawLean.TNG.Begriffe
open AustrianLawLean.TNG.Ruecktritt

/-! ## Anzahlungsverbot (§ 12) -/

/-- Steht § 12 der Annahme einer Gegenleistung entgegen? -/
inductive Annahme where
  /-- § 12 verbietet Fordern und Annehmen (Gegenleistung nicht fällig). -/
  | gesperrt
  /-- § 12 steht nicht mehr entgegen. Andere Schranken (etwa § 15 Abs 3) bleiben. -/
  | freigegeben
  /-- Je nach Lesart des Fristendes (siehe `TNG.Ruecktritt.Fristende.offen`) oder weil das Ende auf einen freien Tag
      fällt (siehe `TNG.Ruecktritt.stand`). -/
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 1 und 2: Darf der Unternehmer am Tag `tag` eine vereinbarte Gegenleistung fordern oder annehmen? Bei
    Teilzeitnutzungs-, Nutzungsvergünstigungs- und Tauschsystemverträgen erst nach Ablauf der Rücktrittsfrist (Abs 1);
    bei Vermittlungsverträgen erst, wenn Veräußerung oder Erwerb tatsächlich stattgefunden hat oder der Vertrag
    anderweitig beendet ist (Parameter `vermittlungErledigt`, Abs 2). -/
def annahme (art : Vertragsart) (l : Lage) (tag : Nat) (vermittlungErledigt : Bool) : Annahme :=
  match art with
  | .vermittlung => if vermittlungErledigt then .freigegeben else .gesperrt
  | .teilzeitnutzung | .nutzungsverguenstigung | .tauschsystem =>
    match stand l tag with
    | .laeuft => .gesperrt
    | .abgelaufen => .freigegeben
    | .offen => .offen

/-- **Satz (§ 12 Abs 1 mit § 10 Abs 1), *ausgewiesen*:** Bei Teilzeitnutzungs-, Nutzungsvergünstigungs- und
    Tauschsystemverträgen ist an keinem Tag zugleich ein formgerechter Rücktritt rechtzeitig und die Annahme einer Zahlung
    freigegeben; ist die Annahme freigegeben, ist der Rücktritt verspätet; und an jedem Tag, an dem der Rücktritt verspätet
    ist, ist die Annahme freigegeben. Für alle Lagen und Tage. Der Beweis ist eine Fallunterscheidung über
    `TNG.Ruecktritt.stand`: Das Modell koppelt beide an dasselbe Fristende, wie § 12 Abs 1 es anordnet. -/
theorem ruecktritt_oder_zahlung (art : Vertragsart) (hart : art ≠ .vermittlung) (l : Lage) (t : Nat) (v : Bool) :
    ¬ (rechtzeitig l t true = some true ∧ annahme art l t v = .freigegeben) ∧
    (annahme art l t v = .freigegeben → rechtzeitig l t true = some false) ∧
    (rechtzeitig l t true = some false → annahme art l t v = .freigegeben) := by
  cases art with
  | vermittlung => exact absurd rfl hart
  | _ =>
    simp only [rechtzeitig, annahme, Bool.not_true, Bool.false_eq_true, ite_false]
    cases stand l t <;> simp

/-- **Grenze (§ 12 Abs 1):** Vertrag vom 10. Juli 2027 ohne Mängel: am Samstag, 24. Juli (letzter Tag der Frist) ist die
    Annahme einer Anzahlung gesperrt, am 25. und 26. Juli offen (das Ende könnte sich auf den Montag verschieben), am
    27. Juli freigegeben. Bei einem Vermittlungsvertrag kommt es auf die Frist nicht an. -/
theorem anzahlung_grenze :
    annahme .teilzeitnutzung sofort.lage (tag 2027 7 24) false = .gesperrt ∧
    annahme .teilzeitnutzung sofort.lage (tag 2027 7 25) false = .offen ∧
    annahme .teilzeitnutzung sofort.lage (tag 2027 7 26) false = .offen ∧
    annahme .teilzeitnutzung sofort.lage (tag 2027 7 27) false = .freigegeben ∧
    annahme .vermittlung sofort.lage (tag 2027 12 1) false = .gesperrt ∧
    annahme .vermittlung sofort.lage (tag 2027 7 11) true = .freigegeben := by decide

/-- Beispiele: Fehlt das Rücktrittsformular, ist die Anzahlung am 24. Juli 2028 (ein Jahr und 14 Tage nach dem Abschluss,
    ein Montag) noch gesperrt und am 25. Juli freigegeben. Treffen beide Mängel zusammen (Formblatt am 1. März 2028), ist
    die Annahme am 1. Dezember 2027 offen. -/
theorem anzahlung_lange_gesperrt :
    annahme .nutzungsverguenstigung { sofort with ruecktrittsformular := none }.lage (tag 2028 7 24) false = .gesperrt ∧
    annahme .nutzungsverguenstigung { sofort with ruecktrittsformular := none }.lage (tag 2028 7 25) false = .freigegeben ∧
    annahme .tauschsystem { sofort with informationen := none, ruecktrittsformular := some ⟨2028, 3, 1⟩ }.lage
      (tag 2027 12 1) false = .offen := by decide

/-- § 12 Abs 3 Satz 1: Was kann der Verbraucher von einer angenommenen Zahlung (`betragCent`) nach § 12 Abs 3 zurückfordern?
    Alles, wenn die Annahme gesperrt war; nach § 12 Abs 3 nichts, wenn sie freigegeben war (andere Rückforderungsgründe,
    etwa nach einem Rücktritt, sind nicht modelliert); `none`, wenn die Annahme je nach Lesart offen ist. -/
def rueckforderbarNach12 (a : Annahme) (betragCent : Nat) : Option Nat :=
  match a with
  | .gesperrt => some betragCent
  | .freigegeben => some 0
  | .offen => none

/-- Nicht-Leerheit: 2 000 € am Tag des Abschlusses angenommen: ganz zurückzufordern; am 27. Juli, nach dem spätesten
    möglichen Fristende: nicht nach § 12 Abs 3; im Zusammentreffen offen. -/
theorem rueckforderung_beispiele :
    rueckforderbarNach12 (annahme .teilzeitnutzung sofort.lage (tag 2027 7 10) false) 200000 = some 200000 ∧
    rueckforderbarNach12 (annahme .teilzeitnutzung sofort.lage (tag 2027 7 27) false) 200000 = some 0 ∧
    rueckforderbarNach12 (annahme .tauschsystem
      { sofort with informationen := none, ruecktrittsformular := some ⟨2028, 3, 1⟩ }.lage (tag 2027 12 1) false)
      200000 = none := by decide

/-- § 12 Abs 3 Satz 2: Zinssatz für zurückzuzahlende Beträge in Basispunkten pro Jahr: Basiszinssatz plus 6 vH (600
    Basispunkte). Der Basiszinssatz ist ein Parameter und kann negativ sein. -/
def rueckzahlungszinssatzBp (basiszinssatzBp : Int) : Int := basiszinssatzBp + 600

/-- Beispiele mit erfundenen Basiszinssätzen: bei −0,50 % sind es 5,50 %, bei 2,00 % sind es 8,00 %. Der Zinssatz bleibt
    über dem Basiszinssatz, um genau 6 Prozentpunkte, für jeden Basiszinssatz. -/
theorem zinssatz_beispiele (b : Int) :
    rueckzahlungszinssatzBp (-50) = 550 ∧ rueckzahlungszinssatzBp 200 = 800 ∧
    rueckzahlungszinssatzBp b - b = 600 := by
  refine ⟨rfl, rfl, ?_⟩
  simp only [rueckzahlungszinssatzBp]; omega

/-! ## Ratenzahlungsplan (§ 15) -/

/-- § 15 Abs 1 Satz 2: Ein Ratenplan teilt das Gesamtentgelt in jährliche Raten gleicher Höhe. Prüft, ob eine Liste von
    Jahresraten (in Cent) diese Bedingung erfüllt. -/
def ratenplanPasst (gesamtCent : Nat) (raten : List Nat) : Bool :=
  raten.sum == gesamtCent && raten.all (· == raten.headD 0)

/-- Die gleich hohe Jahresrate in Cent bei `jahre` Raten, falls es sie gibt (`none`: kein Plan mit gleichen Cent-Beträgen
    möglich; wie dann zu runden ist, sagt § 15 nicht). -/
def jahresrate (gesamtCent jahre : Nat) : Option Nat :=
  if 0 < jahre ∧ gesamtCent % jahre = 0 then some (gesamtCent / jahre) else none

theorem summe_replicate (n r : Nat) : (List.replicate n r).sum = n * r := by
  induction n with
  | zero => simp
  | succ k ih => simp [List.replicate_succ, List.sum_cons, ih, Nat.succ_mul, Nat.add_comm]

theorem replicate_alle_gleich (n r : Nat) : (List.replicate n r).all (· == (List.replicate n r).headD 0) = true := by
  cases n with
  | zero => rfl
  | succ k => simp [List.replicate_succ]

/-- **Befund (§ 15 Abs 1):** Ein Plan aus `n` gleich hohen Jahresraten über das Gesamtentgelt `g` (in Cent) existiert genau
    dann, wenn `n` das Gesamtentgelt teilt. Für alle `g` und `n` (bei `n = 0` nur für `g = 0`, ein leerer Plan). -/
theorem gleiche_raten_gdw_teilbar (g n : Nat) :
    (∃ r, ratenplanPasst g (List.replicate n r) = true) ↔ g % n = 0 := by
  constructor
  · rintro ⟨r, hr⟩
    simp only [ratenplanPasst, Bool.and_eq_true, beq_iff_eq, summe_replicate] at hr
    rw [← hr.1, Nat.mul_mod_right]
  · intro h
    refine ⟨g / n, ?_⟩
    simp only [ratenplanPasst, Bool.and_eq_true, beq_iff_eq, summe_replicate, replicate_alle_gleich, and_true]
    exact Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero h)

/-- `jahresrate` stimmt mit dem Satz überein: Gibt es eine Rate, ergibt sie einen passenden Plan. -/
theorem jahresrate_passt (g n r : Nat) (h : jahresrate g n = some r) :
    ratenplanPasst g (List.replicate n r) = true := by
  simp only [jahresrate] at h
  split at h
  · rename_i hc
    simp only [Option.some.injEq] at h
    subst h
    simp only [ratenplanPasst, Bool.and_eq_true, beq_iff_eq, summe_replicate, replicate_alle_gleich, and_true]
    exact Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero hc.2)
  · simp at h

/-- **Befund:** 1 000 € (100 000 Cent) auf drei Jahre: keine gleichen Cent-Raten (`none`); auf vier Jahre 250 € je Jahr. -/
theorem tausend_euro_drei_jahre :
    jahresrate 100000 3 = none ∧ jahresrate 100000 4 = some 25000 ∧
    ratenplanPasst 100000 [33334, 33333, 33333] = false := by decide

/-- § 15 Abs 2: Erhält der Verbraucher die Zahlungsaufforderung (Tag `erhalt`) spätestens 14 Tage vor dem Fälligkeitstermin
    (Tag `faellig`)? -/
def aufforderungRechtzeitig (erhalt faellig : Nat) : Bool := decide (erhalt + 14 ≤ faellig)

/-- **Grenze beidseitig (§ 15 Abs 2):** Fälligkeit am Tag 100: Aufforderung am Tag 86 rechtzeitig, am Tag 87 nicht. -/
theorem aufforderung_grenze : aufforderungRechtzeitig 86 100 = true ∧ aufforderungRechtzeitig 87 100 = false := by decide

/-- § 15 Abs 3: Darf der Unternehmer eine Rate fordern oder annehmen? Nur mit passendem Ratenplan und rechtzeitiger
    Zahlungsaufforderung. `false` heißt: § 15 Abs 3 verbietet es. -/
def rateForderbar (planPasst : Bool) (erhalt faellig : Nat) : Bool :=
  planPasst && aufforderungRechtzeitig erhalt faellig

/-- Nicht-Leerheit: Plan passt und Aufforderung rechtzeitig: forderbar; Plan mit ungleichen Raten: nicht. -/
theorem rate_forderbar_beispiele :
    rateForderbar (ratenplanPasst 100000 [25000, 25000, 25000, 25000]) 86 100 = true ∧
    rateForderbar (ratenplanPasst 100000 [40000, 20000, 20000, 20000]) 86 100 = false := by decide

/-! ## Kündigung (§ 16) -/

/-- § 16 beim Nutzungsvergünstigungsvertrag (*Lesart*, siehe Kopf; die Vertragsart prüft die Funktion nicht, siehe
    `kuendigungsrechtNachTNG`): Ist eine Kündigung zum nächsten Fälligkeitstermin rechtzeitig? Geprüft werden nur die
    Mindestzahl der Raten und die Frist des Satzes 2, nicht der Fälligkeitstermin selbst. Voraussetzung: mindestens zwei
    Raten entrichtet (Satz 1). Hat der Verbraucher die Aufforderung zur nächsten Rate schon erhalten (Tag `erhalt`), muss
    er spätestens 14 Tage danach kündigen (Satz 2); hat er sie noch nicht erhalten (`none`), setzt Satz 2 keine Frist, und
    das Modell zählt die Kündigung als rechtzeitig (*Lesart*; die Kündigung „zum nächsten Fälligkeitstermin“ aus Satz 1
    prüft die Funktion nicht). -/
def kuendigungRechtzeitig (bezahlteRaten : Nat) (erhalt : Option Nat) (erklaerung : Nat) : Bool :=
  decide (2 ≤ bezahlteRaten) &&
  match erhalt with
  | none => true
  | some e => decide (erklaerung ≤ e + 14)

/-- Letzter Tag der Kündigung nach Erhalt der Aufforderung am Tag `e` (§ 16 Satz 2). -/
def letzterKuendigungstag (e : Nat) : Nat := e + 14

/-- **Grenze beidseitig (§ 16 Satz 1):** Ohne oder nach einer Rate keine Kündigung, nach zwei Raten schon. -/
theorem kuendigung_ab_zweiter_rate :
    kuendigungRechtzeitig 0 none 50 = false ∧ kuendigungRechtzeitig 1 none 50 = false ∧
    kuendigungRechtzeitig 2 none 50 = true := by decide

/-- **Grenze beidseitig (§ 16 Satz 2):** Aufforderung am Tag 86 erhalten: Kündigung am Tag 100 rechtzeitig, am Tag 101 nicht. -/
theorem kuendigung_frist_grenze :
    kuendigungRechtzeitig 2 (some 86) 100 = true ∧ kuendigungRechtzeitig 2 (some 86) 101 = false := by decide

/-- **Satz (§ 15 Abs 2 mit § 16), *ausgewiesen*:** Erhält der Verbraucher die Aufforderung rechtzeitig nach § 15 Abs 2,
    endet seine Kündigungsfrist spätestens am Fälligkeitstermin (einschließlich). Für alle Tage des Erhalts und der
    Fälligkeit.
    Nach dem Entfalten ist die Annahme (`erhalt + 14 ≤ faellig`) schon die Behauptung: Die beiden 14 Tage des Gesetzes
    passen genau aufeinander. -/
theorem kuendigung_vor_faelligkeit (erhalt faellig : Nat) (h : aufforderungRechtzeitig erhalt faellig = true) :
    letzterKuendigungstag erhalt ≤ faellig := by
  simp only [aufforderungRechtzeitig, decide_eq_true_eq] at h
  simp only [letzterKuendigungstag]; omega

/-- **Befund:** Kommt die Aufforderung erst 5 Tage vor dem Fälligkeitstermin (Tag 95 für Tag 100), endet die
    Kündigungsfrist erst am Tag 109, nach dem Termin; die Rate ist dann nach § 15 Abs 3 nicht forderbar. -/
theorem spaete_aufforderung :
    letzterKuendigungstag 95 = 109 ∧ aufforderungRechtzeitig 95 100 = false ∧
    rateForderbar true 95 100 = false := by decide

/-- Gesetzliches Kündigungsrecht im TNG je Fassung und Vertragsart: TNG 1997 keines (OGH RS0115410); TNG 2011 nur beim
    Nutzungsvergünstigungsvertrag (§ 16 im 5. Abschnitt, *Lesart*, ebenso obiter OGH 3 Ob 132/15f, siehe Kopf).
    `false` heißt nur: das TNG gibt keines; andere Kündigungs- und
    Auflösungsgründe (etwa RS0110645, `TNG.Begriffe.wichtigerGrund`) sind damit nicht ausgeschlossen. -/
def kuendigungsrechtNachTNG : Fassung → Vertragsart → Bool
  | .tng1997, _ => false
  | .tng2011, art => art == .nutzungsverguenstigung

/-- **Befund (Novelle):** Ein Nutzungsvergünstigungsvertrag vom 23. Februar 2011 hat nach § 16 ein Kündigungsrecht; für
    einen vom Vortag ordnet § 19 keines der beiden Gesetze an (`TNG.Begriffe.fassung` gibt `none`). Ein
    Teilzeitnutzungsvertrag hat nach keiner der beiden Fassungen ein Kündigungsrecht aus dem TNG, weder vom 22. noch vom
    23. Februar 2011. -/
theorem kuendigungsrecht_novelle :
    (fassung .nutzungsverguenstigung ⟨2011, 2, 23⟩).map (kuendigungsrechtNachTNG · .nutzungsverguenstigung) = some true ∧
    fassung .nutzungsverguenstigung ⟨2011, 2, 22⟩ = none ∧
    (fassung .teilzeitnutzung ⟨2011, 2, 22⟩).map (kuendigungsrechtNachTNG · .teilzeitnutzung) = some false ∧
    (fassung .teilzeitnutzung ⟨2011, 2, 23⟩).map (kuendigungsrechtNachTNG · .teilzeitnutzung) = some false ∧
    (∀ art, kuendigungsrechtNachTNG .tng1997 art = false) := ⟨by decide, by decide, by decide, by decide, fun _ => rfl⟩

/-! ## Strafen (§ 18) -/

/-- Die beiden Strafrahmen des § 18. -/
inductive Uebertretung where
  /-- § 18 Abs 1 (Werbung, Informationen, Vertragsdokument, Hinweise, Übersetzung). -/
  | informationspflicht
  /-- § 18 Abs 2 (Kosten nach Rücktritt entgegen § 11, Zahlungen entgegen § 12 Abs 1 oder 2). -/
  | zahlungsverbot
  deriving DecidableEq, Repr

/-- § 18: Höchstbetrag der Geldstrafe in Euro. -/
def hoechststrafeEuro : Uebertretung → Nat
  | .informationspflicht => 1450
  | .zahlungsverbot => 7260

/-- *Ausgewiesen* (Abgleich mit dem Wortlaut): Die Höchstbeträge sind die des § 18, Abs 1 „bis zu 1 450 Euro“, Abs 2
    „bis zu 7 260 Euro“. -/
theorem hoechststrafe_wortlaut :
    hoechststrafeEuro .informationspflicht = 1450 ∧ hoechststrafeEuro .zahlungsverbot = 7260 := ⟨rfl, rfl⟩

/-- **Befund (§ 18):** Der Strafrahmen für verbotene Zahlungen ist mehr als fünfmal so hoch wie der für
    Informationspflichten, aber weniger als sechsmal. -/
theorem strafrahmen_vergleich :
    5 * hoechststrafeEuro .informationspflicht < hoechststrafeEuro .zahlungsverbot ∧
    hoechststrafeEuro .zahlungsverbot < 6 * hoechststrafeEuro .informationspflicht := by decide


/-! ## Die allgemeinen Sätze an Beispielen -/

/-- `ruecktritt_oder_zahlung` am 27. Juli 2027 (Vertrag `sofort`): Die Annahme ist freigegeben, also ist ein Rücktritt
    an diesem Tag verspätet. -/
example : rechtzeitig sofort.lage (tag 2027 7 27) true = some false :=
  (ruecktritt_oder_zahlung .teilzeitnutzung (by decide) sofort.lage (tag 2027 7 27) false).2.1 (by decide)

/-- `gleiche_raten_gdw_teilbar`: 1 200 € auf vier Jahre geht in gleichen Cent-Raten auf. -/
example : ∃ r, ratenplanPasst 120000 (List.replicate 4 r) = true := (gleiche_raten_gdw_teilbar 120000 4).2 rfl

/-- `kuendigung_vor_faelligkeit`: Aufforderung am Tag 80 für die Fälligkeit am Tag 100, letzter Kündigungstag 94. -/
example : letzterKuendigungstag 80 ≤ 100 := kuendigung_vor_faelligkeit 80 100 rfl

end AustrianLawLean.TNG.Zahlung
