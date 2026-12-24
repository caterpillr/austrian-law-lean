import AustrianLawLean.HbG.Beendigung
import AustrianLawLean.ZPO.Fristberechnung125

/-!
# Hausbesorgergesetz: Einwendungen, Verlängerung der Räumungsfrist und Räumung nach dem Tod (§§ 19 Abs 2, 22 bis 24 HbG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Hausbesorgergesetz – HbG, BGBl. Nr. 16/1970 (Gesetzesnummer
`10008251`): § 19 (`NOR12096157`), § 22 (`NOR12096160`), § 23 (`NOR12096161`), § 24 (`NOR12096162`); §§ 22 und 23 gelten in der
ursprünglichen Fassung seit 1. 7. 1970. ZPO §§ 125 und 126: `ZPO.Fristberechnung125`.

Zitate:
* **§ 19 Abs 2 HbG:** „In einem solchen Fall hat der Hausbesorger die Dienstwohnung binnen 14 Tagen zu räumen.“
* **§ 22 Abs 1 Satz 1 HbG:** „Ist dem Hausbesorger eine Dienstwohnung gemäß § 13 Abs. 1 eingeräumt, so hat die Kündigung (§ 18)
  des Dienstverhältnisses durch den Hauseigentümer gerichtlich zu erfolgen.“
* **§ 22 Abs 2 HbG:** „Die Frist zur Erhebung von Einwendungen beträgt 14 Tage von der Zustellung an gerechnet.“
* **§ 23 Abs 1 HbG:** „Kann ein Hausbesorger in den Fällen der §§ 18 bis 21 für die von ihm zu räumende Dienstwohnung keinen oder
  nur einen offenbar unzulänglichen Ersatz finden, so hat ihm das Bezirksgericht, in dessen Sprengel das Haus liegt, auf Antrag
  eine Verlängerung der Räumungsfrist zu bewilligen, wenn die besonderen Umstände des Falles eine solche Verzögerung der Räumung
  ohne unverhältnismäßige Nachteile für das Haus, den Hauseigentümer oder die Hausbewohner zulassen.“
* **§ 23 Abs 3 HbG:** „Die Verlängerung der Räumungsfrist ist bis zu einem kalendermäßig bestimmten Termin, und zwar in den Fällen
  der §§ 18 und 21 um höchstens fünf Monate, in den Fällen des § 20 um höchstens vier Wochen zu bewilligen.“
* **§ 23 Abs 4 HbG:** „Die Verlängerung ist auf Antrag des Hauseigentümers auf einen Teil der Wohnung zu beschränken, wenn es zur
  Unterbringung des nachfolgenden Hausbesorgers und seiner Einrichtung notwendig ist.“
* **§ 23 Abs 5 HbG:** „Während der Dauer der Verlängerung der Räumungsfrist steht es dem Hauseigentümer frei, die Weiterleistung
  der Hausbesorgerdienste gegen Fortleistung des Entgeltes vom Hausbesorger zu verlangen. In diesem Falle ist Abs. 4 nicht
  anzuwenden. Verweigert der Hausbesorger während der Dauer der Verlängerung die Dienste oder tritt ein Grund ein, der den
  Hauseigentümer gemäß § 20 zur Entlassung berechtigt, so ist auf dessen Antrag nach Einvernehmung des Hausbesorgers (§ 56 EO)
  die Verlängerung zu widerrufen und, wenn die ursprüngliche Räumungsfrist bereits abgelaufen ist, eine neue Räumungsfrist zu
  bestimmen, die auf das zur freiwilligen Räumung unbedingt erforderliche Ausmaß zu beschränken ist.“
* **§ 23 Abs 6 bis 9 HbG:** „Die Rechtsmittelfrist gegen Beschlüsse nach Abs. 1 bis 5 beträgt 14 Tage.“ „Gegen die Entscheidung
  des Gerichtes zweiter Instanz über einen Antrag auf Verlängerung der Räumungsfrist oder auf Widerruf der Verlängerung findet
  kein Rechtsmittel statt.“ „In diesem Verfahren findet kein Kostenersatz zwischen den Parteien statt.“ „Die Frist, mit deren
  Ablauf gemäß § 575 letzter Absatz ZPO Exekutionstitel auf Räumung außer Kraft treten, beträgt für die Dienstwohnung des
  Hausbesorgers sechs Monate.“
* **§ 24 Abs 4 Satz 2 und 3 HbG:** „Die Räumungsfrist kann gerichtlich verlängert werden. Hiebei finden die Bestimmungen, die im
  § 23 für die Verlängerung der Räumungsfrist im Falle der Kündigung (§ 18) vorgesehen sind, sinngemäß Anwendung.“
* **§ 24 Abs 5 HbG:** „Der Hauseigentümer kann die sofortige Räumung eines Teiles der Wohnung verlangen, soweit es zur
  Unterbringung des nachfolgenden Hausbesorgers und seiner Einrichtung erforderlich ist. Dieses Recht steht jedoch dem
  Hauseigentümer so lange nicht zu, als die Hinterbliebenen die Hausbesorgerdienste gegen Fortleistung des Entgeltes verrichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Nur Dienstverhältnisse, die vor dem 1. Juli 2000 abgeschlossen wurden (§ 31 Abs 5, `HbG.Geltung`). §§ 19 und 22 bis 24 haben nur
die ursprüngliche Fassung (seit 1. 7. 1970). Die Fristen rechnen mit dem Kalender `Grundlagen.Fristende.argKalender`;
die Tageszählung rechnet ab dem 1. Jänner 2000: Für
frühere Tage geben die Fristfunktionen `none` bzw. `offen`, obwohl das Gesetz seit 1970 gilt. Ausgenommen ist
`titelAusserKraft`, das nur Kalendermonate zählt.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Webseite, Justiz): Norm „HbG §23“ und „HbG §24“, keine Treffer.

## Befunde

* **14 statt vier Wochen** (`hbg_einwendungen_beispiele`): § 22 Abs 2 HbG gibt dem Hausbesorger 14 Tage für Einwendungen (ab
  Zustellung), endet das auf einen Samstag, Sonntag, Feiertag oder Karfreitag, am nächsten Werktag (§ 126 Abs 2 ZPO).
* **Weiterdienst schließt die Teilung aus** (`teilraeumung_nie_bei_weiterdienst`, `tod_teilraeumung_nie_bei_weiterdienst`): Während
  der Hauseigentümer die Dienste weiter verlangt (Kündigung) oder die Hinterbliebenen sie verrichten (Tod), kann er nicht auf einen
  Teil der Wohnung beschränken.
* **Widerruf** (`hbg_widerruf_beispiele`): Er braucht den Antrag des Hauseigentümers und die laufende Verlängerung; die
  Dienstverweigerung zählt, wenn die Dienste verlangt waren (**Lesart**), ein während der Verlängerung eingetretener
  Entlassungsgrund nach § 20 auch ohne dieses Verlangen.

## Nicht modelliert

* § 23 Abs 8 (kein Kostenersatz zwischen den Parteien).
* Ob eine Wohnung Ersatz und „offenbar unzulänglich“ ist, ob die Umstände die Verzögerung zulassen: Wertungen (Eingaben).
* § 22 Abs 3 (Exekutionstitel nach § 1 Z 4 EO) und die Anwendung der §§ 562 bis 564 und 567 bis 575 ZPO.
* Die Rekursfrist nach § 23 Abs 6, wenn sie in eine Zeit des § 222 ZPO fällt: Ob die Hemmung in diesem Verfahren gilt, ist nicht
  geprüft (`rekursfrist` gibt dort `none`).
* Der Beginn der Sechsmonatsfrist des § 23 Abs 9 ist der in § 575 ZPO bestimmte Zeitpunkt (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19 Abs 2, 22 bis 24 HbG | `teilraeumung_nie_bei_weiterdienst`, `verlaengerung_nie_bei_feststehendem_mangel`, `hbg_einwendungen_beispiele`

namespace AustrianLawLean.HbG.Raeumung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender Ende)
open AustrianLawLean.HbG.Beendigung (Aufloesung Kuendiger antragRechtzeitig)

/-- Erster Tag, für den die Tageszählung des Kalenders rechnet (`Datum.toTag` zählt ab 2000). -/
def erfasstAb : Datum := ⟨2000, 1, 1⟩

/-- Liegt der Tag im gezählten Zeitraum? Für frühere Tage rechnen die Fristfunktionen nicht. -/
def zaehlbar (d : Datum) : Bool := Datum.le erfasstAb d

/-! ## Gerichtliche Kündigung und Einwendungen (§ 22) -/

/-- § 22 Abs 1 Satz 1: Muss die Kündigung gerichtlich erfolgen? `some true`, wenn der Hauseigentümer kündigt und dem
    Hausbesorger eine Dienstwohnung nach § 13 Abs 1 eingeräumt ist; sonst sagt die Bestimmung nichts (`none`). -/
def gerichtlicheKuendigung (wer : Kuendiger) (dienstwohnung13Abs1 : Bool) : Option Bool :=
  if wer = .hauseigentuemer && dienstwohnung13Abs1 then some true else none

/-- **Beispiel:** Nur die Kündigung durch den Hauseigentümer bei eingeräumter Dienstwohnung. -/
theorem kuendigungsform_beispiele :
    gerichtlicheKuendigung .hauseigentuemer true = some true ∧ gerichtlicheKuendigung .hauseigentuemer false = none ∧
    gerichtlicheKuendigung .hausbesorger true = none := by decide

/-- § 22 Abs 2: Ende der Frist für Einwendungen: 14 Tage ab Zustellung (der Zustellungstag zählt nicht mit), verschoben nach
    § 126 Abs 2 ZPO. Für Zustellungen vor dem 1. Jänner 2000 `none` (Tageszählung). -/
def einwendungsfrist (zustellung : Datum) : Option Ende :=
  if !zaehlbar zustellung then none
  else some (Regel.zpo126.ende argKalender (Datum.toTag zustellung + 14))

/-- Sind die Einwendungen am Tag `erhoben` rechtzeitig? -/
def einwendungenRechtzeitig (zustellung erhoben : Datum) : Option Wertung :=
  if !zaehlbar erhoben then none
  else (einwendungsfrist zustellung).map (fun e => e.rechtzeitig (Datum.toTag erhoben))

set_option maxRecDepth 20000 in
/-- **Beispiele (Grenzen):** Zustellung am Montag, 2. März 2026: letzter Tag 16. März, der 17. ist zu spät. Zustellung am
    Freitag, 20. März 2026: der 14. Tag ist Karfreitag, 3. April, die Frist endet am Dienstag, 7. April (Ostermontag am 6.).
    Zustellung vor 2000: nicht gerechnet. -/
theorem hbg_einwendungen_beispiele :
    einwendungenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja ∧
    einwendungenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein ∧
    einwendungenRechtzeitig ⟨2026, 3, 20⟩ ⟨2026, 4, 7⟩ = some .ja ∧
    einwendungenRechtzeitig ⟨2026, 3, 20⟩ ⟨2026, 4, 8⟩ = some .nein ∧
    einwendungsfrist ⟨1999, 12, 31⟩ = none ∧ (einwendungsfrist ⟨2000, 1, 1⟩).isSome = true := by decide

/-! ## Räumung nach vorzeitiger Auflösung (§ 19 Abs 2) -/

/-- § 19 Abs 2: Ende der Räumungsfrist nach vorzeitiger Auflösung: 14 Tage ab der Auflösung, verschoben nach Art 5 EuFrÜb
    (**Lesart** zum Leistungsende, § 903 ABGB). Nur für Entlassung und Austritt; bei Kündigung und vor 2000 `none`. -/
def raeumungsfristEnde (a : Aufloesung) (aufgeloestAm : Datum) : Option Ende :=
  if !zaehlbar aufgeloestAm then none
  else (HbG.Beendigung.raeumungsfristTage a).map (fun n => Regel.zivilrecht.ende argKalender (Datum.toTag aufgeloestAm + n))

set_option maxRecDepth 20000 in
/-- **Sperre vor 2000:** Die Fristfunktionen rechnen dort nicht, ab 1. Jänner 2000 schon. -/
theorem raeumung_vor_2000 :
    raeumungsfristEnde .entlassung ⟨1999, 12, 31⟩ = none ∧ (raeumungsfristEnde .entlassung ⟨2000, 1, 1⟩).isSome = true := by
  decide

/-- **Beispiel:** Entlassung am Montag, 2. März 2026: Räumung bis Montag, 16. März; nach Kündigung nennt das Gesetz keine Frist. -/
theorem raeumungsfrist_beispiele :
    (raeumungsfristEnde .entlassung ⟨2026, 3, 2⟩).map (·.spaet) = some (Datum.toTag ⟨2026, 3, 16⟩) ∧
    raeumungsfristEnde .kuendigung ⟨2026, 3, 2⟩ = none := by decide

/-! ## Verlängerung der Räumungsfrist (§ 23 Abs 1 bis 3) -/

/-- § 23 Abs 2 Satz 1: Ist der Antrag rechtzeitig? `ja`, wenn er die Vorlaufzeit ohne Verschiebung wahrt
    (`HbG.Beendigung.antragRechtzeitig`). Ob der letzte Tag einer rückwärts gerechneten Frist von einem freien Tag auf den
    nächsten Werktag rückt, sagt der Text nicht: Liegt der Antrag nur dann rechtzeitig, `offen`; ebenso vor 2000, auch wenn nur
    der rechnerisch letzte Antragstag vor 2000 liegt. -/
def antragsfristGewahrt (art : Aufloesung) (antrag ablauf : Datum) : Wertung :=
  if !(zaehlbar antrag && zaehlbar ablauf) then .offen
  else if antragRechtzeitig art antrag ablauf then .ja
  else if Datum.toTag ablauf < HbG.Beendigung.antragVorlaufTage art then .offen
  else if (Regel.zivilrecht.ende argKalender
      (Datum.toTag ablauf - HbG.Beendigung.antragVorlaufTage art)).rechtzeitig (Datum.toTag antrag) = .nein then .nein
  else .offen

set_option maxRecDepth 20000 in
/-- **Beispiele (Antragsfrist):** Ablauf Sonntag, 14. Juni 2026: der 14. Tag davor ist Sonntag, 31. Mai; Antrag an diesem Tag
    rechtzeitig, am Montag, 1. Juni, offen, am 2. Juni verspätet. -/
theorem raeumung_antragsfrist_beispiele :
    antragsfristGewahrt .kuendigung ⟨2026, 5, 31⟩ ⟨2026, 6, 14⟩ = .ja ∧
    antragsfristGewahrt .kuendigung ⟨2026, 6, 1⟩ ⟨2026, 6, 14⟩ = .offen ∧
    antragsfristGewahrt .kuendigung ⟨2026, 6, 2⟩ ⟨2026, 6, 14⟩ = .nein ∧
    antragsfristGewahrt .kuendigung ⟨1999, 1, 1⟩ ⟨1999, 6, 1⟩ = .offen := by decide

/-- § 23 Abs 1 und 2: Muss das Bezirksgericht die Verlängerung bewilligen? Rechtzeitiger Antrag, kein oder nur offenbar
    unzulänglicher Ersatz und Umstände, die die Verzögerung ohne unverhältnismäßige Nachteile zulassen. -/
def verlaengerungZuBewilligen (art : Aufloesung) (antrag ablauf : Datum) (ersatzFehltOderUnzulaenglich : Wertung)
    (umstaendeLassenZu : Wertung) : Wertung :=
  Wertung.und (antragsfristGewahrt art antrag ablauf)
    (Wertung.und ersatzFehltOderUnzulaenglich umstaendeLassenZu)

/-- **Satz (Feststehender Mangel):** Steht eine der drei Voraussetzungen als fehlend fest, ist die Verlängerung nicht zu
    bewilligen, auch wenn die anderen offen sind. -/
theorem verlaengerung_nie_bei_feststehendem_mangel (art : Aufloesung) (antrag ablauf : Datum) (e u : Wertung)
    (h : antragsfristGewahrt art antrag ablauf = .nein ∨ e = .nein ∨ u = .nein) :
    verlaengerungZuBewilligen art antrag ablauf e u = .nein := by
  unfold verlaengerungZuBewilligen
  rcases h with h | h | h
  · rw [h]
    cases e <;> cases u <;> rfl
  · subst h
    cases antragsfristGewahrt art antrag ablauf <;> cases u <;> rfl
  · subst h
    cases antragsfristGewahrt art antrag ablauf <;> cases e <;> rfl

example : verlaengerungZuBewilligen .entlassung ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ .ja .nein = .nein :=
  verlaengerung_nie_bei_feststehendem_mangel .entlassung ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ .ja .nein (Or.inr (Or.inr rfl))

/-- § 23 Abs 3: Spätester Termin, bis zu dem verlängert werden darf: fünf Monate (Kündigung und Austritt) bzw. vier Wochen
    (Entlassung) nach dem Ablauf der ursprünglichen Räumungsfrist; für Abläufe vor 2000 `none`. -/
def hoechstTermin (art : Aufloesung) (ablauf : Datum) : Option Datum :=
  if !zaehlbar ablauf then none
  else some (match art with
    | .kuendigung | .austritt => Datum.plusMonate ablauf 5
    | .entlassung => Datum.plusTage ablauf 28)

/-- § 23 Abs 3: Ist der kalendermäßig bestimmte Termin zulässig? Nach dem Ablauf und nicht nach dem Höchsttermin. -/
def terminZulaessig (art : Aufloesung) (ablauf termin : Datum) : Option Bool :=
  (hoechstTermin art ablauf).map (fun h => Datum.lt ablauf termin && Datum.le termin h)

set_option maxRecDepth 20000 in
/-- **Beispiele (Grenzen):** Ablauf der Räumungsfrist am 30. April 2026: nach Kündigung bis 30. September, nicht bis 1. Oktober;
    nach Entlassung bis 28. Mai, nicht bis 29. Mai. Ein Termin am Ablauftag verlängert nichts. -/
theorem raeumungstermin_grenzen :
    terminZulaessig .kuendigung ⟨2026, 4, 30⟩ ⟨2026, 9, 30⟩ = some true ∧
    terminZulaessig .kuendigung ⟨2026, 4, 30⟩ ⟨2026, 10, 1⟩ = some false ∧
    terminZulaessig .austritt ⟨2026, 4, 30⟩ ⟨2026, 9, 30⟩ = some true ∧
    terminZulaessig .entlassung ⟨2026, 4, 30⟩ ⟨2026, 5, 28⟩ = some true ∧
    terminZulaessig .entlassung ⟨2026, 4, 30⟩ ⟨2026, 5, 29⟩ = some false ∧
    terminZulaessig .entlassung ⟨2026, 4, 30⟩ ⟨2026, 4, 30⟩ = some false := by decide

/-! ## Teilbeschränkung und Widerruf (§ 23 Abs 4 und 5) -/

/-- § 23 Abs 4 und 5 Satz 2: Ist die Verlängerung auf einen Teil der Wohnung zu beschränken? Auf Antrag des Hauseigentümers, wenn
    es für den Nachfolger notwendig ist; nicht, wenn der Hauseigentümer die Weiterleistung der Dienste verlangt. -/
def teilbeschraenkung (antragEigentuemer weiterleistungVerlangt : Bool) (notwendig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (antragEigentuemer && !weiterleistungVerlangt)) notwendig

/-- **Satz (Weiterleistung sperrt die Teilung):** Verlangt der Hauseigentümer die Weiterleistung, ist nie zu beschränken. -/
theorem teilraeumung_nie_bei_weiterdienst (a : Bool) (n : Wertung) : teilbeschraenkung a true n = .nein := by
  unfold teilbeschraenkung
  cases a <;> cases n <;> rfl

example : teilbeschraenkung true true .ja = .nein := teilraeumung_nie_bei_weiterdienst true .ja

/-- § 23 Abs 5 Satz 3: Ist die Verlängerung zu widerrufen? Antrag des Hauseigentümers während laufender Verlängerung, und
    Dienstverweigerung nach verlangter Weiterleistung, oder es tritt während der Verlängerung ein Grund ein, der nach § 20 zur
    Entlassung berechtigt (`neuerEntlassungsgrund`; der Grund, aus dem schon entlassen wurde, zählt nicht). -/
def widerruf (antragEigentuemer laeuft weiterleistungVerlangt dienstVerweigert : Bool) (neuerEntlassungsgrund : Wertung) :
    Wertung :=
  Wertung.und (Wertung.ofBool (antragEigentuemer && laeuft))
    (Wertung.oder (Wertung.ofBool (weiterleistungVerlangt && dienstVerweigert)) neuerEntlassungsgrund)

/-- § 23 Abs 5 Satz 3 letzter Halbsatz: Ist eine neue (auf das Unerlässliche beschränkte) Räumungsfrist zu bestimmen? Nur beim
    Widerruf, wenn die ursprüngliche Frist schon abgelaufen ist. -/
def neueFristNoetig (widerrufen ursprueglicheFristAbgelaufen : Bool) : Bool := widerrufen && ursprueglicheFristAbgelaufen

/-- **Beispiele (Widerruf):** Verweigerung nach verlangter Weiterleistung; ohne Verlangen nicht (**Lesart**); Entlassungsgrund
    genügt; offener Grund bleibt offen; ohne Antrag oder nach Ende der Verlängerung nie. -/
theorem hbg_widerruf_beispiele :
    widerruf true true true true .nein = .ja ∧ widerruf true true false true .nein = .nein ∧
    widerruf true true false false .ja = .ja ∧ widerruf true true false false .offen = .offen ∧
    widerruf false true true true .ja = .nein ∧ widerruf true false true true .ja = .nein ∧
    neueFristNoetig true true = true ∧ neueFristNoetig true false = false ∧ neueFristNoetig false true = false := by decide

/-! ## Rechtsmittel, Kosten und Exekutionstitel (§ 23 Abs 6 bis 9) -/

/-- § 23 Abs 6: Ende der Frist für ein Rechtsmittel gegen Beschlüsse nach Abs 1 bis 5: 14 Tage ab Zustellung (§ 126 Abs 2 ZPO).
    Fällt die Zeit bis zum rechnerischen Ende in eine der Zeiten des § 222 Abs 1 ZPO, `none` (Hemmung nicht geprüft); ebenso
    vor 2000. -/
def rekursfrist (zustellung : Datum) : Option Ende :=
  if !zaehlbar zustellung || (ZPO.Fristberechnung125.zeitraeume zustellung.jahr).any
      (fun z => decide (z.1 ≤ Datum.toTag zustellung + 14 ∧ Datum.toTag zustellung ≤ z.2)) then none
  else some (Regel.zpo126.ende argKalender (Datum.toTag zustellung + 14))

/-- § 23 Abs 7: Gibt es gegen die Entscheidung des Gerichtes zweiter Instanz über Verlängerung oder Widerruf ein Rechtsmittel?
    `some false`; über andere Entscheidungen sagt Abs 7 nichts (`none`). -/
def weiteresRechtsmittel (zweiteInstanz ueberVerlaengerungOderWiderruf : Bool) : Option Bool :=
  if zweiteInstanz && ueberVerlaengerungOderWiderruf then some false else none

/-- § 23 Abs 9: Ende der Frist, nach der der Exekutionstitel auf Räumung außer Kraft tritt: sechs Monate nach dem in § 575 ZPO
    bestimmten Zeitpunkt (Eingabe). -/
def titelAusserKraft (beginn : Datum) : Datum := Datum.plusMonate beginn 6

set_option maxRecDepth 20000 in
/-- **Beispiele (§ 23 Abs 6, 7 und 9):** Zustellung am 2. März 2026: letzter Tag für den Rekurs 16. März; im Juli nicht beurteilt
    (§ 222 ZPO). Kein Rechtsmittel gegen den zweitinstanzlichen Beschluss. Sechs Monate ab 30. April: 30. Oktober. -/
theorem hbg_raeumungsverfahren_beispiele :
    (rekursfrist ⟨2026, 3, 2⟩).map (·.spaet) = some (Datum.toTag ⟨2026, 3, 16⟩) ∧ rekursfrist ⟨2026, 7, 10⟩ = none ∧
    rekursfrist ⟨2026, 12, 15⟩ = none ∧ weiteresRechtsmittel true true = some false ∧
    weiteresRechtsmittel false true = none ∧ titelAusserKraft ⟨2026, 4, 30⟩ = ⟨2026, 10, 30⟩ := by decide

/-! ## Räumung nach dem Tod des Hausbesorgers (§ 24) -/

/-- § 24 Abs 2 bis 4: Ende der Räumungsfrist der Hinterbliebenen: die Monate des `HbG.Beendigung.raeumungsfristTodMonate` ab dem
    Todestag, verschoben nach Art 5 EuFrÜb (**Lesart** zum Leistungsende). Für Todestage vor 2000 `none`. -/
def raeumungsfristNachTod (tod : Datum) (dienstjahre : Nat) (hinterbliebeneDienen : Bool) : Option Ende :=
  if !zaehlbar tod then none
  else some (Regel.zivilrecht.ende argKalender
    (Datum.toTag (Datum.plusMonate tod (HbG.Beendigung.raeumungsfristTodMonate dienstjahre hinterbliebeneDienen))))

/-- § 24 Abs 4 Satz 3: Für die Verlängerung gelten die Bestimmungen des § 23 für die Kündigung sinngemäß: Antrag spätestens 14
    Tage vor dem Ablauf, höchstens fünf Monate. -/
def verlaengerungNachTod : Aufloesung := .kuendigung

/-- § 24 Abs 5: Kann der Hauseigentümer die sofortige Räumung eines Teiles verlangen? Soweit für den Nachfolger erforderlich,
    nicht solange die Hinterbliebenen die Dienste gegen Fortleistung des Entgeltes verrichten. -/
def teilraeumungNachTod (erforderlich : Wertung) (hinterbliebeneDienen : Bool) : Wertung :=
  Wertung.und erforderlich (Wertung.ofBool (!hinterbliebeneDienen))

/-- **Satz (Weiterdienst sperrt die Teilräumung nach dem Tod):** Solange die Hinterbliebenen dienen, besteht das Recht nicht. -/
theorem tod_teilraeumung_nie_bei_weiterdienst (e : Wertung) : teilraeumungNachTod e true = .nein := by
  cases e <;> rfl

example : teilraeumungNachTod .ja true = .nein := tod_teilraeumung_nie_bei_weiterdienst .ja

set_option maxRecDepth 20000 in
/-- **Beispiele (§ 24):** Tod am 15. Jänner 2026, 12 Dienstjahre, ohne Weiterarbeit drei Monate: 15. April; mit Weiterarbeit fünf
    Monate: der 15. Juni. Antrag auf Verlängerung bis 1. April (14 Tage vorher) rechtzeitig, am 2. April nicht. -/
theorem hbg_raeumung_tod_beispiele :
    (raeumungsfristNachTod ⟨2026, 1, 15⟩ 12 false).map (·.spaet) = some (Datum.toTag ⟨2026, 4, 15⟩) ∧
    (raeumungsfristNachTod ⟨2026, 1, 15⟩ 12 true).map (·.spaet) = some (Datum.toTag ⟨2026, 6, 15⟩) ∧
    raeumungsfristNachTod ⟨1970, 6, 30⟩ 12 false = none ∧
    antragsfristGewahrt verlaengerungNachTod ⟨2026, 4, 1⟩ ⟨2026, 4, 15⟩ = .ja ∧
    antragsfristGewahrt verlaengerungNachTod ⟨2026, 4, 2⟩ ⟨2026, 4, 15⟩ = .nein ∧
    teilraeumungNachTod .ja false = .ja ∧ teilraeumungNachTod .offen false = .offen := by decide

set_option maxRecDepth 20000 in
/-- **Sperre vor 2000 (§§ 23, 24):** Rekursfrist, Höchsttermin, Frist nach dem Tod, Einwendungen und Antragsfrist. Liegt nur
    der rechnerisch letzte Antragstag vor 2000, `offen`. -/
theorem raeumung_verfahren_vor_2000 :
    rekursfrist ⟨1999, 12, 31⟩ = none ∧ (rekursfrist ⟨2000, 3, 1⟩).isSome = true ∧
    hoechstTermin .entlassung ⟨1999, 12, 31⟩ = none ∧ (hoechstTermin .entlassung ⟨2000, 1, 1⟩).isSome = true ∧
    raeumungsfristNachTod ⟨1999, 12, 31⟩ 12 false = none ∧ (raeumungsfristNachTod ⟨2000, 1, 1⟩ 12 false).isSome = true ∧
    einwendungenRechtzeitig ⟨2026, 3, 2⟩ ⟨1999, 12, 31⟩ = none ∧
    antragsfristGewahrt .kuendigung ⟨2000, 1, 3⟩ ⟨2000, 1, 3⟩ = .offen ∧
    antragsfristGewahrt .kuendigung ⟨2000, 1, 1⟩ ⟨2000, 6, 1⟩ = .ja ∧
    antragsfristGewahrt .kuendigung ⟨1999, 12, 31⟩ ⟨2000, 6, 1⟩ = .offen := by decide

end AustrianLawLean.HbG.Raeumung
