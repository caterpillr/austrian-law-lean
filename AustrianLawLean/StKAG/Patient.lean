import AustrianLawLean.SKAG.Patient

/-!
# Steiermärkisches Krankenanstaltengesetz 2012: Krankengeschichte, Begleitperson, Entlassung, Obduktion (§§ 36, 68, 70, 71 StKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Gesetzesnummer 20000106): § 36 (`LST40025302`, ab 10. Dezember 2019),
§ 68 (`LST40001667`, ab 7. Dezember 2012), § 70 (`LST40025324`, ab 1. Jänner 2020), § 71 (`LST40019886`, ab 26. April 2016).
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 36 Abs 7:** „dies grundsätzlich für die Dauer der Behandlung und nach deren Abschluss für mindestens 30 Jahre, bei
  Röntgenbildern, Videoaufnahmen und anderen Bestandteilen von Krankengeschichten, deren Beweiskraft nicht 30 Jahre hindurch
  gegeben ist, für mindestens zehn Jahre, falls nicht die ärztliche Leitung der Krankenanstalt aus besonderen Gründen für den
  Einzelfall eine längere Aufbewahrung anordnet“
* **§ 36 Abs 11:** „Soweit die oben stehenden Bestimmungen für ambulante Untersuchungen und Behandlungen in Betracht kommen, gelten
  sie mit der Maßgabe, dass die Aufbewahrungsfrist mindestens 10 Jahre beträgt.“
* **§ 68 Abs 2:** „Im Übrigen sind nicht anstaltsbedürftige Begleitpersonen aufzunehmen, wenn dies räumlich möglich ist.“
* **§ 70 Abs 1:** „In Anstaltspflege befindliche Personen sind zu entlassen, wenn sie auf Grund des Ergebnisses einer
  anstaltsärztlichen Untersuchung der Anstaltspflege nicht mehr bedürfen.“
* **§ 70 Abs 3:** „Anstaltsbedürftige Personen sind zu entlassen, wenn ihre Überstellung in eine andere Krankenanstalt notwendig
  wird und sichergestellt ist.“
* **§ 70 Abs 4:** „Eine vorzeitige Entlassung ist nicht zulässig, wenn die in Anstaltspflege befindliche Person auf Grund
  besonderer Vorschriften von einer Behörde in die Krankenanstalt eingewiesen worden ist.“
* **§ 71 Abs 2:** „Liegt keiner der im Abs. 1 erwähnten Fälle vor und hat die/der Verstorbene nicht schon bei Lebzeiten einer
  Obduktion zugestimmt, darf eine Obduktion nur mit Zustimmung der nächsten Angehörigen vorgenommen werden.“

## Stichtage

Alle Funktionen rechnen Fassungen ab 7. Dezember 2012 (Inkrafttreten, § 118) und geben davor `offen`. Die Aufbewahrungsfristen
(§ 36 Abs 7 und 11), die Entlassungsgründe (§ 70 Abs 1 und 3) und die Obduktion (§ 71 Abs 1 und 2) haben seit 2012 dieselben Rechtsfolgen (§ 36 Abs 7 nennt Videoaufnahmen erst in späterer Fassung, vorher fielen sie
unter die anderen Bestandteile);
spätere Änderungen betreffen Verweise, Befunde und die Übermittlung des Entlassungsbriefs.

## Rechtsprechung

Keine Entscheidung zu §§ 36, 68, 70 und 71 StKAG gefunden (RIS am 25. Dezember 2026): Abfrage nach der Norm ‚StKAG § 36‘
(Justiz, VwGH, LVwG) ohne Treffer; Suchworte ‚Obduktion‘ und ‚Krankenanstalt‘ und ‚Angehörigen‘ ohne Treffer. Ein Stand der
Suche, kein Beweis, dass es keine gibt.

## Befunde

* **Begleitperson: Steiermark muss, Salzburg darf nur ausnahmsweise (`begleitung_steiermark_salzburg`):** Ist Platz, ist in der
  Steiermark auch die sonstige Begleitperson aufzunehmen; in Salzburg braucht es besonders berücksichtigungswürdige Fälle und die
  Einwilligung der ärztlichen Leitung.
* **Verstoß gegen die Hausordnung (`verstoss_kein_grund`):** § 70 nennt ihn nicht als Entlassungsgrund; § 56 Abs 1 SKAG schon. Das
  Modell sagt für die Steiermark nur, dass § 70 keinen Grund gibt, nicht, dass eine Entlassung verboten ist.

**Annahmen (Lesarten):** (1) Die Aufbewahrungsfrist endet am gleichen Tag 10 oder 30 Jahre nach dem Abschluss der Behandlung;
ohne Verschiebung. (2) Bei haltbaren Bildern lässt der Satzbau 10 oder 30 Jahre offen (wie in Salzburg).

## Geltungsbeginn

Siehe ‚Stichtage‘.

## Nicht modelliert

Die Aufnahmevormerke (§ 36 Abs 1), Inhalte der Krankengeschichte und Befunde (§ 36 Abs 2 bis 6 und 8 bis 10), Entlassungsbrief,
Bestätigung, Verständigung und Todesnachricht (§ 70 im Übrigen), die Niederschrift zur Obduktion (§ 71 Abs 3 und 4), die
Aufnahme (§ 67, siehe `StKAG/Betrieb.lean`).

@nicht-modelliert 20000106/p36/abs1: Führung der Aufnahmebücher und deren Inhalt.
@nicht-modelliert 20000106/p36/abs2: Inhalt der Krankengeschichte, Aufzählung der Eintragungen.
@nicht-modelliert 20000106/p36/abs2a: Nachreichen ausstehender Befunde.
@nicht-modelliert 20000106/p36/abs3: Niederschriften über Entnahmen.
@nicht-modelliert 20000106/p36/abs4: Verbot, anvertraute Geheimnisse aufzunehmen; nicht Gegenstand dieses Moduls.
@nicht-modelliert 20000106/p36/abs5: wer die Aufzeichnungen führt.
@nicht-modelliert 20000106/p36/abs6: Unterfertigung der Krankengeschichte.
@nicht-modelliert 20000106/p36/abs8: Übermittlung von Kopien; eigenes Paket.
@nicht-modelliert 20000106/p36/abs9: Mitteilungen an die Gesundheitsbehörden.
@nicht-modelliert 20000106/p36/abs10: Vorbehalt zugunsten wissenschaftlicher Gutachten.
@nicht-modelliert 20000106/p70/abs2: Entlassungsbrief, Inhalt und Empfänger.
@nicht-modelliert 20000106/p70/abs5: Untersuchung vor der Entlassung und Bestätigung.
@nicht-modelliert 20000106/p70/abs6: Verständigung des Sozialhilfeträgers.
@nicht-modelliert 20000106/p70/abs7: Todesnachricht, Information über die Obduktion und Verabschiedung; eigenes Paket.
@nicht-modelliert 20000106/p70/abs8: Abschlussdokumentation in der Ambulanz.
@nicht-modelliert 20000106/p71/abs3: Niederschrift über die Obduktion.
@nicht-modelliert 20000106/p71/abs4: Inhalt der Obduktionsniederschrift.
-/

-- Modultabelle: §§ 36, 68, 70 und 71 StKAG (Aufbewahrung, Begleitperson, Entlassung, Obduktion) | `begleitung_steiermark_salzburg`

namespace AustrianLawLean.StKAG.Patient

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SKAG.Patient

/-- Inkrafttreten des StKAG (§ 118). -/
def inKraft : Datum := ⟨2012, 12, 7⟩

/-! ## Aufbewahrung (§ 36 Abs 7 und 11) -/

/-- Ist die Mindestfrist am Tag `heute` abgelaufen? `angeordnetBis`: letzter Tag einer von der ärztlichen Leitung im Einzelfall
angeordneten längeren Aufbewahrung (`none`: keine Anordnung).
@key 20000106/p36/abs7
@key 20000106/p36/abs11 -/
def mindestfristAbgelaufen (b : Bestandteil) (abschluss : Datum) (angeordnetBis : Option Datum) (heute : Datum) : Wertung :=
  if Datum.lt heute inKraft then .offen
  else
    let nachAnordnung := match angeordnetBis with
      | none => true
      | some a => Datum.lt a heute
    if !nachAnordnung then .nein
    else if Datum.lt (Datum.plusJahre abschluss (mindestjahre true b)) heute then .ja
    else if Datum.lt (Datum.plusJahre abschluss (mindestjahre false b)) heute then .offen else .nein

/-- Solange die Anordnung läuft, ist die Frist nie abgelaufen. -/
theorem anordnung_verlaengert (b : Bestandteil) (a anord heute : Datum) (h : Datum.lt heute inKraft = false)
    (ho : Datum.lt anord heute = false) : mindestfristAbgelaufen b a (some anord) heute = .nein := by
  simp [mindestfristAbgelaufen, h, ho]

theorem aufbewahrung_grenze_stmk :
    mindestfristAbgelaufen .krankengeschichte ⟨2013, 3, 15⟩ none ⟨2043, 3, 15⟩ = .nein ∧
      mindestfristAbgelaufen .krankengeschichte ⟨2013, 3, 15⟩ none ⟨2043, 3, 16⟩ = .ja ∧
      mindestfristAbgelaufen .ambulant ⟨2013, 3, 15⟩ (some ⟨2025, 1, 7⟩) ⟨2025, 1, 7⟩ = .nein ∧
      mindestfristAbgelaufen .ambulant ⟨2013, 3, 15⟩ (some ⟨2025, 1, 7⟩) ⟨2025, 1, 8⟩ = .ja ∧
      mindestfristAbgelaufen (.bildOderVideo true) ⟨2013, 3, 15⟩ none ⟨2030, 1, 7⟩ = .offen ∧
      mindestfristAbgelaufen .ambulant ⟨2000, 3, 15⟩ none ⟨2012, 12, 6⟩ = .offen := by
  decide +kernel

/-! ## Begleitperson (§ 68) -/

/-- § 68 Abs 1 und 2. -/
def begleitperson (stichtag : Datum) (gemeinsamNoetig raeumlichMoeglich : Bool) : Begleitung :=
  if Datum.lt stichtag inKraft then .offen
  else if gemeinsamNoetig || raeumlichMoeglich then .muss else .keinePflicht

/-- Mit Platz, ohne Notwendigkeit, ohne Einwilligung: Steiermark muss aufnehmen, Salzburg darf nicht. Ohne Platz
sagt § 68 Abs 2 nur, dass keine Pflicht besteht. -/
theorem begleitung_steiermark_salzburg :
    begleitperson ⟨2026, 1, 7⟩ false true = .muss ∧
      SKAG.Patient.begleitperson ⟨2026, 1, 7⟩ false .ja false true = .nichtZulaessig := by
  decide +kernel

theorem begleitung_faelle :
    begleitperson ⟨2026, 1, 7⟩ true false = .muss ∧ begleitperson ⟨2026, 1, 7⟩ false false = .keinePflicht ∧
      begleitperson ⟨2012, 1, 7⟩ true true = .offen := by
  decide +kernel

/-! ## Entlassung (§ 70) -/

/-- Ergebnis: zu entlassen, § 70 gibt keinen Grund, offen. -/
inductive Entlassung where
  | zuEntlassen
  | keinGrundInP70
  | offen
  deriving DecidableEq, Repr

/-- § 70 Abs 1 und 3. `verstoss` (gegen die Anstaltsordnung) nennt § 70 nicht.
@key 20000106/p70/abs1
@key 20000106/p70/abs3 -/
def entlassung (stichtag : Datum) (beduerftigNichtMehr : Wertung) (ueberstellung : Bool) (_verstoss : Wertung) : Entlassung :=
  if Datum.lt stichtag inKraft then .offen
  else match Wertung.oder beduerftigNichtMehr (Wertung.ofBool ueberstellung) with
    | .ja => .zuEntlassen
    | .nein => .keinGrundInP70
    | .offen => .offen

/-- Der Verstoß gegen die Anstaltsordnung ändert nach § 70 nichts. -/
theorem verstoss_unerheblich (s : Datum) (b v v' : Wertung) (u : Bool) : entlassung s b u v = entlassung s b u v' := rfl

theorem verstoss_kein_grund :
    entlassung ⟨2026, 1, 7⟩ .nein false .ja = .keinGrundInP70 ∧
      SKAG.Patient.zuEntlassen ⟨2026, 1, 7⟩ ⟨.nein, false, .ja, .nein, false⟩ = .ja := by
  decide +kernel

theorem entlassung_faelle :
    entlassung ⟨2026, 1, 7⟩ .ja false .nein = .zuEntlassen ∧ entlassung ⟨2026, 1, 7⟩ .nein true .nein = .zuEntlassen ∧
      entlassung ⟨2026, 1, 7⟩ .offen false .nein = .offen ∧ entlassung ⟨2012, 1, 7⟩ .ja true .nein = .offen := by
  decide +kernel

/-- § 70 Abs 4: eine behördlich eingewiesene Person darf nicht vorzeitig entlassen werden.
@key 20000106/p70/abs4 -/
def vorzeitig (stichtag : Datum) (eingewiesen : Bool) : Vorzeitig :=
  if Datum.lt stichtag inKraft then .offen else if eingewiesen then .unzulaessig else .mitNiederschrift

theorem vorzeitig_faelle_stmk :
    vorzeitig ⟨2026, 1, 7⟩ true = .unzulaessig ∧ vorzeitig ⟨2026, 1, 7⟩ false = .mitNiederschrift ∧
      vorzeitig ⟨2012, 1, 7⟩ false = .offen := by
  decide +kernel

/-! ## Obduktion (§ 71) -/

/-- § 71 Abs 1 und 2; die Regel ist die des § 57 SKAG.
@key 20000106/p71/abs1
@key 20000106/p71/abs2 -/
def obduktion (stichtag : Datum) (oeffentlich angeordnet : Bool) (interesse : Wertung)
    (lebzeitenZugestimmt angehoerigeStimmenZu : Bool) : Obduktion :=
  if Datum.lt stichtag inKraft then .offen
  else obduktionRegel oeffentlich angeordnet interesse lebzeitenZugestimmt angehoerigeStimmenZu

theorem obduktion_faelle_stmk :
    obduktion ⟨2026, 1, 7⟩ true false .nein false false = .darfNicht ∧
      obduktion ⟨2026, 1, 7⟩ true true .nein false false = .muss ∧
      obduktion ⟨2026, 1, 7⟩ true false .nein false true = .darf ∧
      obduktion ⟨2012, 1, 7⟩ true true .ja true true = .offen := by
  decide +kernel

example : mindestfristAbgelaufen .ambulant ⟨2000, 1, 3⟩ (some ⟨2030, 1, 7⟩) ⟨2026, 1, 7⟩ = .nein :=
  anordnung_verlaengert _ _ _ _ (by decide +kernel) (by decide +kernel)
example : entlassung ⟨2026, 1, 7⟩ .nein false .ja = entlassung ⟨2026, 1, 7⟩ .nein false .nein :=
  verstoss_unerheblich _ _ _ _ _

end AustrianLawLean.StKAG.Patient
