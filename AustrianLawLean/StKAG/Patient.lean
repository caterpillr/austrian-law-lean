import AustrianLawLean.SKAG.Patient

/-!
# Steiermärkisches Krankenanstaltengesetz 2012: Krankengeschichte, Begleitperson, Entlassung, Obduktion (§§ 36, 68, 70, 71 StKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Gesetzesnummer 20000106): § 36 (`LST40025302`, ab 10. Dezember 2019),
§ 68 (`LST40001667`, ab 7. Dezember 2012), § 70 (`LST40025324`, ab 1. Jänner 2020), § 71 (`LST40019886`, ab 26. April 2016).
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 36 Abs 7:** „dies a) grundsätzlich für die Dauer der Behandlung und nach deren Abschluss für mindestens 30 Jahre, b) bei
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

**Öffentlich oder privat:** §§ 68, 70 und 71 stehen im 3. Teil (öffentliche Anstalten). Für private gilt nach § 105 StKAG
(`LST40025308`, ab 10. Dezember 2019) davon nur § 70 Abs 2 bis 5 (Abs 2 mit Maßgabe), § 71 mit der Maßgabe der Z 2, sowie § 69.
§ 68 und § 70 Abs 1 stehen nicht darin. § 36 (2. Teil) gilt für alle. § 69 (`LST40001668`): „Unbedingt notwendige Erste
ärztliche Hilfe darf in öffentlichen Krankenanstalten niemandem verweigert werden.“ (über § 105 Z 3 auch in privaten).

* **§ 105 Z 2:** „Der § 71 (Leichenöffnungen) mit der Maßgabe, dass Obduktionen durchzuführen sind, wenn diese wegen
  diagnostischer Unklarheiten des Falles oder wegen eines vorgenommenen operativen Eingriffes erforderlich sind. Über jede
  Leichenöffnung ist eine Niederschrift aufzunehmen.“
* **§ 105 Z 2 bis 9. Dezember 2019** (`LST40001704`, `LST40019897`, `LST40022195`): „Leichenöffnungen (§ 71) dürfen nur mit
  Zustimmung der nächsten Angehörigen der/des Verstorbenen und nur dann, wenn ein geeigneter Raum vorhanden ist, vorgenommen
  werden. Über jede Leichenöffnung ist eine Niederschrift aufzunehmen.“ Die Z 1 und 3 lauten in allen Fassungen seit 2012
  gleich.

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
* **Verstoß gegen die Hausordnung** (Wortlaut): § 70 nennt ihn nicht als Entlassungsgrund; § 56 Abs 1 SKAG schon. Das
  Modell sagt für die Steiermark nur, dass § 70 keinen Grund gibt, nicht, dass eine Entlassung verboten ist.

**Annahmen (Lesarten):** (1) Die Aufbewahrungsfrist endet am gleichen Tag 10 oder 30 Jahre nach dem Abschluss der Behandlung;
ohne Verschiebung. (2) Bei haltbaren Bildern lässt der Satzbau 10 oder 30 Jahre offen (wie in Salzburg).
(3) Bei privaten Anstalten ab Dezember 2019: ohne Unklarheit oder Eingriff ist die Obduktion `offen`. Davor entscheidet § 105 Z 2
(Zustimmung der Angehörigen und geeigneter Raum); eine behördliche oder gerichtliche Anordnung ist dort `offen`.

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
open AustrianLawLean.Krankenanstalten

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
    let frist : Wertung :=
      if Datum.lt (Datum.plusJahre abschluss (mindestjahre true b)) heute then .ja
      else if Datum.lt (Datum.plusJahre abschluss (mindestjahre false b)) heute then .offen else .nein
    match angeordnetBis with
    | none => frist
    | some a =>
      if Datum.lt a heute then frist
      else match b with
        | .bildOderVideo _ => .nein
        | _ => if frist == .nein then .nein else .offen

/-- Solange die Anordnung läuft, ist die Frist für Bilder und Videoaufnahmen nicht abgelaufen. Ob der Nachsatz ‚falls nicht die
ärztliche Leitung …‘ auch die übrige Krankengeschichte meint, lässt der Satzbau offen. -/
theorem anordnung_verlaengert (h' : Bool) (a anord heute : Datum) (h : Datum.lt heute inKraft = false)
    (ho : Datum.lt anord heute = false) : mindestfristAbgelaufen (.bildOderVideo h') a (some anord) heute = .nein := by
  simp [mindestfristAbgelaufen, h, ho]

theorem aufbewahrung_grenze_stmk :
    mindestfristAbgelaufen .krankengeschichte ⟨2013, 3, 15⟩ none ⟨2043, 3, 15⟩ = .nein ∧
      mindestfristAbgelaufen .krankengeschichte ⟨2013, 3, 15⟩ none ⟨2043, 3, 16⟩ = .ja ∧
      mindestfristAbgelaufen .ambulant ⟨2013, 3, 15⟩ (some ⟨2025, 1, 7⟩) ⟨2025, 1, 7⟩ = .offen ∧
      mindestfristAbgelaufen .ambulant ⟨2013, 3, 15⟩ (some ⟨2025, 1, 7⟩) ⟨2025, 1, 8⟩ = .ja ∧
      mindestfristAbgelaufen (.bildOderVideo true) ⟨2013, 3, 15⟩ none ⟨2030, 1, 7⟩ = .offen ∧
      mindestfristAbgelaufen .ambulant ⟨2000, 3, 15⟩ none ⟨2012, 12, 6⟩ = .offen := by
  decide +kernel

/-! ## Begleitperson (§ 68) -/

/-- § 68 Abs 1 und 2. § 68 gilt für private Anstalten nicht: dort `offen`.
@key 20000106/p68 -/
def begleitperson (stichtag : Datum) (art : Anstaltsart) (gemeinsamNoetig raeumlichMoeglich : Bool) : Begleitung :=
  if Datum.lt stichtag inKraft then .offen
  else if art != .oeffentlich then .offen
  else if gemeinsamNoetig || raeumlichMoeglich then .muss else .keinePflicht

/-- Mit Platz, ohne Notwendigkeit, ohne Einwilligung: Steiermark muss aufnehmen, Salzburg darf nicht. Ohne Platz
sagt § 68 Abs 2 nur, dass keine Pflicht besteht. -/
theorem begleitung_steiermark_salzburg :
    begleitperson ⟨2026, 1, 7⟩ .oeffentlich false true = .muss ∧
      SKAG.Patient.begleitperson ⟨2026, 1, 7⟩ .oeffentlich false .ja false true = .nichtZulaessig := by
  decide +kernel

theorem begleitung_faelle :
    begleitperson ⟨2026, 1, 7⟩ .oeffentlich true false = .muss ∧ begleitperson ⟨2026, 1, 7⟩ .oeffentlich false false = .keinePflicht ∧
      begleitperson ⟨2012, 1, 7⟩ .oeffentlich true true = .offen ∧ begleitperson ⟨2026, 1, 7⟩ .privat false true = .offen ∧
      begleitperson ⟨2026, 1, 7⟩ .privatGemeinnuetzig true true = .offen := by
  decide +kernel

/-! ## Entlassung (§ 70) -/

/-- Ergebnis: zu entlassen, § 70 gibt keinen Grund, offen. -/
inductive Entlassung where
  | zuEntlassen
  | keinGrundInP70
  | offen
  deriving DecidableEq, Repr

/-- § 70 Abs 1 und 3. Einen Verstoß gegen die Anstaltsordnung nennt § 70 nicht. Für private Anstalten gilt Abs 1 nicht: nur die
Überstellung (Abs 3) ist dort ein Grund, der Umstand ‚nicht mehr anstaltsbedürftig‘ allein ist `offen`.
@key 20000106/p70/abs1
@key 20000106/p70/abs3 -/
def entlassung (stichtag : Datum) (art : Anstaltsart) (beduerftigNichtMehr : Wertung) (ueberstellung : Bool) : Entlassung :=
  if Datum.lt stichtag inKraft then .offen
  else match Wertung.oder (if art == .oeffentlich || beduerftigNichtMehr == .nein then beduerftigNichtMehr else .offen)
      (Wertung.ofBool ueberstellung) with
    | .ja => .zuEntlassen
    | .nein => .keinGrundInP70
    | .offen => .offen

theorem verstoss_kein_grund :
    entlassung ⟨2026, 1, 7⟩ .oeffentlich .nein false = .keinGrundInP70 ∧
      SKAG.Patient.zuEntlassen ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, false, .ja, .nein, false⟩ = .ja := by
  decide +kernel

theorem entlassung_faelle :
    entlassung ⟨2026, 1, 7⟩ .oeffentlich .ja false = .zuEntlassen ∧ entlassung ⟨2026, 1, 7⟩ .oeffentlich .nein true = .zuEntlassen ∧
      entlassung ⟨2026, 1, 7⟩ .oeffentlich .offen false = .offen ∧ entlassung ⟨2012, 1, 7⟩ .oeffentlich .ja true = .offen ∧
      entlassung ⟨2026, 1, 7⟩ .privat .ja false = .offen ∧ entlassung ⟨2026, 1, 7⟩ .privat .ja true = .zuEntlassen ∧
      entlassung ⟨2026, 1, 7⟩ .privatGemeinnuetzig .nein false = .keinGrundInP70 := by
  decide +kernel

/-- § 70 Abs 4: eine behördlich eingewiesene Person darf nicht vorzeitig entlassen werden. Er gilt über § 105 Z 3 auch für private
Anstalten, darum keine Eingabe zur Art der Anstalt.
@key 20000106/p70/abs4 -/
def vorzeitig (stichtag : Datum) (eingewiesen : Bool) : Vorzeitig :=
  if Datum.lt stichtag inKraft then .offen else if eingewiesen then .unzulaessig else .mitNiederschrift

theorem vorzeitig_faelle_stmk :
    vorzeitig ⟨2026, 1, 7⟩ true = .unzulaessig ∧ vorzeitig ⟨2026, 1, 7⟩ false = .mitNiederschrift ∧
      vorzeitig ⟨2012, 1, 7⟩ false = .offen := by
  decide +kernel

/-! ## Obduktion (§ 71) -/

/-- § 71 Abs 1 und 2 (die Regel ist die des § 57 SKAG), für private Anstalten § 105 Z 2. `raumVorhanden`: ein geeigneter Raum ist
vorhanden (nur private bis 9. Dezember 2019).
@key 20000106/p71/abs1
@key 20000106/p71/abs2
@key 20000106/p105/z2

@key 20000106/p105/t1
@key 20000106/p105/z2/satz1
@nicht-modelliert 20000106/p105/z2/satz2: Niederschrift über die Obduktion.
@key 20000106/p105/z3
@key 20000106/p105/z5
@nicht-modelliert 20000106/p105/z4: Konsiliarapotheker in selbstständigen Ambulatorien.
@nicht-modelliert 20000106/p105/z4a: Arzneimittelkommission, Organisationspflicht.
@nicht-modelliert 20000106/p105/z6: Abrechnung der Leistungen in gemeinnützigen Anstalten; die Höhe der Gebühren ist nicht Gegenstand. -/
def obduktion (stichtag : Datum) (art : Anstaltsart) (angeordnet : Bool) (interesse unklarOderEingriff : Wertung)
    (lebzeitenZugestimmt angehoerigeStimmenZu raumVorhanden : Bool) : Obduktion :=
  if Datum.lt stichtag inKraft then .offen
  else match art with
    | .oeffentlich => obduktionRegel angeordnet interesse unklarOderEingriff lebzeitenZugestimmt angehoerigeStimmenZu
    | _ =>
      if Datum.lt stichtag ⟨2019, 12, 10⟩ then
        if angeordnet then .offen else if angehoerigeStimmenZu && raumVorhanden then .darf else .darfNicht
      else obduktionMassgabe unklarOderEingriff

theorem obduktion_faelle_stmk :
    obduktion ⟨2026, 1, 7⟩ .oeffentlich false .nein .nein false false false = .darfNicht ∧
      obduktion ⟨2026, 1, 7⟩ .oeffentlich true .nein .nein false false false = .muss ∧
      obduktion ⟨2026, 1, 7⟩ .oeffentlich false .nein .nein false true false = .darf ∧
      obduktion ⟨2012, 1, 7⟩ .oeffentlich true .ja .ja true true true = .offen := by
  decide +kernel

/-- Private Anstalten: bis 9. Dezember 2019 nur mit Zustimmung der Angehörigen und geeignetem Raum, seither Pflicht bei
Unklarheit oder Eingriff. -/
theorem obduktion_privat_stmk :
    obduktion ⟨2019, 12, 9⟩ .privat false .ja .ja true true true = .darf ∧
      obduktion ⟨2019, 12, 9⟩ .privatGemeinnuetzig false .ja .ja true true false = .darfNicht ∧
      obduktion ⟨2019, 12, 9⟩ .privat false .ja .ja true false true = .darfNicht ∧
      obduktion ⟨2019, 12, 9⟩ .privat true .nein .nein false true true = .offen ∧
      obduktion ⟨2019, 12, 10⟩ .privat false .nein .ja false false false = .muss ∧
      obduktion ⟨2019, 12, 10⟩ .privat false .ja .nein true true true = .offen := by
  decide +kernel

example : mindestfristAbgelaufen (.bildOderVideo true) ⟨2000, 1, 3⟩ (some ⟨2030, 1, 7⟩) ⟨2026, 1, 7⟩ = .nein :=
  anordnung_verlaengert _ _ _ _ (by decide +kernel) (by decide +kernel)

end AustrianLawLean.StKAG.Patient
