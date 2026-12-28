import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KAKuG.Aufnahme
import AustrianLawLean.KAKuG.Krankengeschichte

/-!
# Im Spital: Hilfe im Notfall, Begleitung, Entlassung, Obduktion (§§ 22 bis 25 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 22 (`NOR40134463`), § 23 (`NOR12130374`), § 24 (`NOR40211928`), § 25 (`NOR40112684`), § 40 (`NOR40211933`).

* **Notfall:** Dringend nötige erste ärztliche Hilfe darf kein Spital verweigern, auch kein privates.
* **Säugling oder Mutter im Spital:** Geht es nur gemeinsam, werden beide aufgenommen. Für andere Begleitpersonen entscheidet das Landesgesetz.
* **Entlassung:** Ein Spitalsarzt untersucht vorher. Den Entlassungsbrief schreibt das Spital unverzüglich, und der Patient bestimmt, wer ihn bekommt.
* **Obduktion:** Ist sie wegen einer unklaren Diagnose oder einer Operation erforderlich, braucht es keine Zustimmung der Familie.
* **Private Spitäler:** §§ 22 bis 25 stehen im Abschnitt über öffentliche Spitäler. Für private gilt, was § 40 Abs 1 aufzählt.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 22 gilt in dieser Fassung seit 30. Dezember 2011, § 23 seit 27. November 1993, § 24 seit 1. Jänner 2020, § 25 seit 17. Dezember 2009. Frühere Zeiten sind nicht geprüft.

Die Pflicht zur Aufnahme, die Entlassung auf Wunsch und die Verständigung des Sozialhilfeträgers stehen in `KAKuG/Aufnahme.lean`.

## Rechtsprechung

Gesucht am 28. Dezember 2026: Rechtssätze von VwGH, OGH und VfGH zu `KAKuG §22` bis `§25`, dazu Entscheidungstexte mit Suchworten wie Obduktion, Entlassungsbrief, unabweisbar, Begleitperson, Revers.

* **OGH 25. 9. 2015, 5 Ob 26/15g:** Eine unklare Diagnose genügt für die Obduktion in einem öffentlichen Spital. Eine starke Vermutung schließt Unklarheit nicht aus. Ein weiteres wissenschaftliches Interesse ist nicht nötig. Der religiöse Einwand der Mutter änderte daran nichts.
* **OGH 10. 9. 2014, 7 Ob 113/14i:** Für privat veranlasste Obduktionen gelten in öffentlichen und in privaten Spitälern § 25 Abs 2 und § 40 Abs 1 lit b samt den Landesgesetzen.
* **OGH 11. 5. 2010, 4 Ob 36/10p:** § 23 Abs 1 verlangt keine Lebensgefahr, dringender Bedarf genügt. Das Spital muss klären, ob jemand Hilfe braucht. Es haftet auch für einen Pfleger, der den Arzt nicht holt.
* **OGH RS0122596 (4 Ob 140/07b):** Erste ärztliche Hilfe wiegt schwerer als das Hausrecht des Spitals, auch wenn sich der Patient früher schlecht benommen hat.
* **VwGH 19. 3. 2009, 2009/18/0060:** Die medizinische Notversorgung hängt nicht davon ab, ob jemand versichert ist.
* **VwGH 25. 5. 2022, Ra 2020/11/0007:** Wer operiert wird, darf aufgenommen werden, auch ohne anstaltsbedürftig zu sein. Selbständige Ambulatorien dürfen nicht stationär behandeln.
* **OGH RS0119263 (2 Ob 27/03i, 4 Ob 241/18x):** Kann das Spital die nötige Behandlung nicht selbst leisten, muss es den Patienten in ein anderes überstellen.
* **OGH 24. 9. 2019, 8 Ob 70/19f:** Wer auf eigenen Wunsch geht, muss gewarnt werden. Wie genau, hängt vom Einzelfall ab. Das Spital haftet nicht, wenn der Patient auch nach voller Aufklärung gegangen wäre.

## Zweifel

* **Entlassungsbrief an den Patienten selbst:** Der Satz lautet „diesem oder“ dem Arzt „und“ bei Bedarf weiteren Stellen. Das Modell liest die weiteren Stellen nur zur zweiten Möglichkeit. Man kann sie auch zu beiden lesen.
* **Obduktion im Privatspital:** § 40 Abs 1 lit b nennt nur unklare Diagnose und Operation. Für eine Anordnung der Behörde und andere Interessen ist das Ergebnis ohne Zustimmung `offen`. Eine Anordnung kann nach anderen Gesetzen trotzdem gelten.
* **Private Psychiatrien:** Nach § 41 mit § 38f könnten §§ 22 und 24 dort ganz gelten, nicht nur im Rahmen des § 40. Das ist unklar, das Modell rechnet nur nach § 40.
* **Verstorbener war dagegen:** Dazu sagt § 25 nichts. Bei den Gründen des Abs 1 rechnet das Modell mit der Pflicht zur Obduktion.
* **Mehrere nächste Angehörige:** Wer dazugehört und ob alle zustimmen müssen, sagt § 25 nicht. Die Zustimmung ist eine Eingabe.

## Nicht modelliert

* @nicht-modelliert 10010285/p22/abs6: In welchem Spital jemand Patient ist, wenn er in einer ausgelagerten Einheit liegt, reine Zuordnung.
* @nicht-modelliert 10010285/p23/abs2/satz2: Auftrag an das Land, andere Begleitpersonen je nach Platz zuzulassen. Ob es das getan hat, ist bei `mitaufnehmen` eine Eingabe.
* @nicht-modelliert 10010285/p24/abs2/satz2: Aufbau des Entlassungsbriefs, „übersichtlich und zusammengefasst“.
* @nicht-modelliert 10010285/p40/abs1/satz1: Was für private Spitäler gilt, Verweis auf die Hauptstücke A bis C.
* @nicht-modelliert 10010285/p40/abs1/litb/satz2: Niederschrift über jede Obduktion auch im Privatspital, Pflicht ohne Bedingung.
* @nicht-modelliert 10010285/p40/abs1/litc: Liste der Regeln für private Spitäler. Zu §§ 23, 24 und 26 steht sie in den Funktionen hier und in `KAKuG/Ambulanz.lean`, für die übrigen nicht gerechnet.
* @nicht-modelliert 10010285/p40/abs1/litd: Weitere Regeln für gemeinnützige Spitäler, folgt mit den Gebühren.
* @nicht-modelliert 10010285/p40/abs1/lite: Kontrolle des Arzneivorrats in Ambulatorien, folgt mit den privaten Spitälern.
* @nicht-modelliert 10010285/p40/abs2: Die Länder können Fortbetriebsrechte regeln, reine Möglichkeit.
* @nicht-modelliert 10010285/p40/abs3: Rechnung nach der Behandlung, folgt mit den privaten Spitälern.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 22 bis 25 KAKuG: Notfall, Begleitpersonen, Schritte der Entlassung, Entlassungsbrief, Obduktion, OGH 5 Ob 26/15g, 4 Ob 36/10p | `notfall_hilfe`, `entlassung_schritte`, `obduktion_oeffentlich`, `obduktion_privat`

namespace AustrianLawLean.KAKuG.Spitalsaufenthalt

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Aufnahme (§ 22) -/

/-- Warum jemand stationär aufgenommen werden soll. -/
inductive Grund where
  /-- Geistiger oder körperlicher Zustand. `noetig`: Er erfordert nach ärztlicher Untersuchung die Aufnahme. -/
  | gesundheitszustand (noetig : Wertung)
  | operation
  /-- Befund oder Gutachten in einem Verfahren über Leistungen. `eingewiesen`: Ein Sozialversicherungsträger oder ein Gericht weist dafür ein. -/
  | begutachtung (eingewiesen : Bool)
  /-- Gesunde Person für die klinische Prüfung eines Arzneimittels oder Medizinprodukts. -/
  | klinischePruefung
  /-- Maßnahme der Fortpflanzungsmedizin. `noetig`: Dafür braucht es die Aufnahme. -/
  | fortpflanzungsmedizin (noetig : Wertung)
  /-- Die Entbindung steht unmittelbar bevor (§ 22 Abs 4). -/
  | entbindung
  /-- Einweisung durch eine Behörde auf Grund besonderer Vorschriften (§ 22 Abs 4). -/
  | behoerdlicheEinweisung
  /-- Etwas anderes, etwa Erholung oder Pflege ohne ärztliche Behandlung. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 22 Abs 2 Satz 1 und Abs 3: Darf das Spital jemanden aus diesem Grund stationär aufnehmen? Unabweisbare nach Abs 4 muss es sogar aufnehmen (`Aufnahme.aufnahme`). Für Begleitpersonen gilt § 23 Abs 2. Für private Spitäler gilt § 22 nicht allgemein, dort ist es `offen`.
    * @key 10010285/p22/abs2/satz1
    * @key 10010285/p22/abs3 -/
def grundGenuegt (oeffentlich : Bool) (g : Grund) : Wertung :=
  if oeffentlich then (match g with
    | .gesundheitszustand noetig | .fortpflanzungsmedizin noetig => noetig
    | .operation | .klinischePruefung | .entbindung | .behoerdlicheEinweisung => .ja
    | .begutachtung eingewiesen => ofBool eingewiesen
    | .anderer => .nein)
  else .offen

/-- **Wer ins öffentliche Spital darf:** Eine Operation, eine bevorstehende Geburt oder die Einweisung durch eine Behörde genügen. Erholung oder Pflege ohne ärztliche Behandlung genügt nicht. -/
theorem gruende_der_aufnahme :
    grundGenuegt true (.gesundheitszustand .ja) = .ja ∧ grundGenuegt true (.gesundheitszustand .nein) = .nein ∧ grundGenuegt true (.fortpflanzungsmedizin .ja) = .ja ∧ grundGenuegt true (.fortpflanzungsmedizin .nein) = .nein ∧
    grundGenuegt true .operation = .ja ∧ grundGenuegt true .klinischePruefung = .ja ∧ grundGenuegt true .entbindung = .ja ∧ grundGenuegt true .behoerdlicheEinweisung = .ja ∧ grundGenuegt true (.begutachtung true) = .ja ∧ grundGenuegt true (.begutachtung false) = .nein ∧ grundGenuegt true .anderer = .nein ∧
    grundGenuegt false .operation = .offen ∧ grundGenuegt false .anderer = .offen := by decide

/-- § 22 Abs 1 Satz 2: Steht der Aufnahme für höchstens einen Tag etwas entgegen? `eigeneEinheit`: Das Spital hat eine Abteilung, ein Department oder einen Fachschwerpunkt für das Fach. `voraussichtlichNoetig`: Bei einem Zwischenfall würde man eine solche Einheit voraussichtlich brauchen. § 40 nennt Abs 1 für private Spitäler nicht, dort ist es `offen`.
    * @key 10010285/p22/abs1/satz2 -/
def tagesaufnahmeUnzulaessig (oeffentlich eigeneEinheit : Bool) (voraussichtlichNoetig : Wertung) : Wertung :=
  if oeffentlich then und (ofBool (!eigeneEinheit)) voraussichtlichNoetig else .offen

/-- **Tagesklinik ohne eigene Abteilung:** Ist bei einem Zwischenfall voraussichtlich eine Abteilung des Fachs nötig, darf das öffentliche Spital den Patienten nicht für einen Tag aufnehmen. -/
theorem tagesklinik_ohne_abteilung :
    tagesaufnahmeUnzulaessig true false .ja = .ja ∧ tagesaufnahmeUnzulaessig true false .nein = .nein ∧ tagesaufnahmeUnzulaessig true true .ja = .nein ∧ tagesaufnahmeUnzulaessig false false .ja = .offen := by decide

/-! ## Notfall und Begleitung (§ 23) -/

/-- § 23 Abs 1: Muss das Spital sofort helfen? `noetig`: Erste ärztliche Hilfe ist unbedingt notwendig. Versicherung, Geld oder früheres Verhalten zählen nicht. Für private Spitäler gilt das nach § 40 Abs 1 lit c ebenso. `offen` heißt: § 23 Abs 1 sagt dazu nichts.
    * @key 10010285/p23/abs1 -/
def sofortHelfen (noetig : Wertung) : Wertung := if noetig = .ja then .ja else .offen

/-- **Notfall:** Ist erste ärztliche Hilfe unbedingt nötig, muss das Spital helfen. -/
theorem notfall_hilfe : sofortHelfen .ja = .ja ∧ sofortHelfen .nein = .offen := by decide

/-- Wer mit aufgenommen werden will, ohne selbst Spitalspflege zu brauchen. -/
inductive Begleitung where
  /-- Säugling und Mutter oder andere Begleitperson, oder Mutter und ihr Säugling: Die Aufnahme geht nur gemeinsam. -/
  | saeuglingNurGemeinsam
  /-- Jede andere Begleitperson. `nachLandesgesetz`: Das Gesetz des Landes erlaubt die Aufnahme, es berücksichtigt dabei den Platz im Spital. -/
  | sonstige (nachLandesgesetz : Wertung)
  deriving DecidableEq, Repr

/-- § 23 Abs 2: Darf die Begleitperson im Spital bleiben? § 40 nennt Abs 2 für private Spitäler nicht, dort ist es `offen`.
    * @key 10010285/p23/abs2/satz1 -/
def mitaufnehmen (oeffentlich : Bool) (b : Begleitung) : Wertung :=
  if oeffentlich then (match b with
    | .saeuglingNurGemeinsam => .ja
    | .sonstige nachLandesgesetz => nachLandesgesetz)
  else .offen

/-- **Säugling und Mutter:** Geht es nur gemeinsam, nimmt das öffentliche Spital beide auf. Bei anderen Begleitpersonen kommt es auf das Landesgesetz an. -/
theorem begleitung_im_spital :
    mitaufnehmen true .saeuglingNurGemeinsam = .ja ∧ mitaufnehmen true (.sonstige .ja) = .ja ∧ mitaufnehmen true (.sonstige .nein) = .nein ∧ mitaufnehmen false .saeuglingNurGemeinsam = .offen := by decide

/-! ## Entlassung (§ 24) -/

/-- § 24 Abs 1 Satz 2: Ist jemand, der noch Spitalspflege braucht, wegen einer Überstellung zu entlassen? `notwendig`: Er muss in ein anderes Spital. `sichergestellt`: Dessen Aufnahme ist gesichert. `nein` heißt nur, dass dieser Satz die Entlassung nicht trägt.
    * @key 10010285/p24/abs1/satz2 -/
def wegenUeberstellungEntlassen (notwendig : Wertung) (sichergestellt : Bool) : Wertung := und notwendig (ofBool sichergestellt)

/-- **Verlegung in ein anderes Spital:** Sie muss notwendig und gesichert sein. -/
theorem ueberstellung_nur_gesichert :
    wegenUeberstellungEntlassen .ja true = .ja ∧ wegenUeberstellungEntlassen .ja false = .nein ∧ wegenUeberstellungEntlassen .nein true = .nein := by decide

/-- Was das Spital bei einer Entlassung tun muss. -/
inductive Schritt where
  /-- Untersuchung, ob der Patient geheilt, gebessert oder ungeheilt geht. -/
  | untersuchung
  /-- Entlassungsschein und unverzüglich ein Entlassungsbrief mit Angaben zur weiteren Betreuung. -/
  | entlassungsbrief
  /-- Träger der Sozialhilfe rechtzeitig vorher verständigen. -/
  | sozialhilfeVerstaendigen
  /-- Vor möglichen Folgen warnen und das schriftlich festhalten. -/
  | warnungMitNiederschrift
  deriving DecidableEq, Repr

/-- § 24 Abs 1 Satz 3, Abs 2 Satz 1, Abs 3 und 4: Was muss das Spital bei der Entlassung tun? `alleinMoeglich`: Der Patient kann sich selbst überlassen werden. `vorzeitig`: Er geht auf Wunsch früher. § 40 Abs 1 lit c nennt Abs 3 (Sozialhilfe) für private Spitäler nicht.
    * @key 10010285/p24/abs1/satz3
    * @key 10010285/p24/abs2/satz1 -/
def schritte (oeffentlich alleinMoeglich vorzeitig : Bool) : List Schritt :=
  [.untersuchung, .entlassungsbrief] ++ (if Aufnahme.sozialhilfetraegerVerstaendigen oeffentlich alleinMoeglich = .ja then [.sozialhilfeVerstaendigen] else []) ++
    (if vorzeitig then [.warnungMitNiederschrift] else [])

/-- **Entlassung:** Untersuchung und Entlassungsbrief gehören immer dazu. Kommt jemand allein nicht zurecht, verständigt das öffentliche Spital vorher die Sozialhilfe. Wer früher gehen will, wird gewarnt. -/
theorem entlassung_schritte :
    schritte true true false = [.untersuchung, .entlassungsbrief] ∧ schritte true false false = [.untersuchung, .entlassungsbrief, .sozialhilfeVerstaendigen] ∧
    schritte false false false = [.untersuchung, .entlassungsbrief] ∧ schritte false true true = [.untersuchung, .entlassungsbrief, .warnungMitNiederschrift] := by decide

/-- Wer den Entlassungsbrief bekommt. -/
inductive Empfaenger where
  | patient
  /-- Arzt oder Zahnarzt, der eingewiesen hat oder weiterbehandelt. -/
  | arzt
  /-- Vorgesehene Angehörige eines Gesundheitsberufs, etwa die Hauskrankenpflege. -/
  | gesundheitsberuf
  /-- Vorgesehene Einrichtung für Pflege und Betreuung. -/
  | einrichtung
  deriving DecidableEq, Repr

/-- § 24 Abs 2 Satz 5: Wem übermittelt das Spital den Entlassungsbrief? `anSich`: Der Patient will ihn selbst, sonst geht er an den Arzt. `bedarfBeruf` und `bedarfEinrichtung`: Diese Stellen brauchen ihn für die weitere Betreuung.
    * @key 10010285/p24/abs2/satz5
    * @key 10010285/p24/abs2/z1
    * @key 10010285/p24/abs2/z2
    * @key 10010285/p24/abs2/z3 -/
def briefAn (anSich bedarfBeruf bedarfEinrichtung : Bool) : List Empfaenger :=
  if anSich then [.patient]
  else .arzt :: ((if bedarfBeruf then [.gesundheitsberuf] else []) ++ (if bedarfEinrichtung then [.einrichtung] else []))

/-- **Entlassungsbrief:** Der Patient entscheidet, ob er ihn selbst bekommt oder sein Arzt. -/
theorem entlassungsbrief_empfaenger :
    briefAn true true true = [.patient] ∧ briefAn false false false = [.arzt] ∧ briefAn false true false = [.arzt, .gesundheitsberuf] ∧ briefAn false false true = [.arzt, .einrichtung] := by decide

/-- § 24 Abs 2 Satz 3 und 4: Darf der Entlassungsbrief dieses Medikament empfehlen? `imKodex`: Es entspricht dem Erstattungskodex und den Richtlinien für sparsames Verschreiben. `medizinischNoetig`: Es ist trotzdem medizinisch notwendig, dann braucht es allenfalls die Bewilligung der Krankenkasse. `aufKassenkosten`: Der Patient bekommt es auf Kosten der Krankenversicherung, das zählt nur im Privatspital (§ 40 Abs 1 lit c).
    * @key 10010285/p24/abs2/satz3
    * @key 10010285/p24/abs2/satz4 -/
def medikamentEmpfehlen (oeffentlich aufKassenkosten imKodex : Bool) (medizinischNoetig : Wertung) : Wertung :=
  if imKodex || (!oeffentlich && !aufKassenkosten) then .ja else medizinischNoetig

/-- **Medikament im Entlassungsbrief:** Außerhalb des Erstattungskodex darf es das Spital nur bei medizinischer Notwendigkeit empfehlen. Im Privatspital gilt das, wenn die Krankenkasse zahlt. -/
theorem medikament_im_entlassungsbrief :
    medikamentEmpfehlen true true true .nein = .ja ∧ medikamentEmpfehlen true true false .nein = .nein ∧ medikamentEmpfehlen true true false .ja = .ja ∧
    medikamentEmpfehlen true false false .nein = .nein ∧ medikamentEmpfehlen false true false .nein = .nein ∧ medikamentEmpfehlen false false false .nein = .ja := by decide

/-! ## Obduktion (§ 25) -/

/-- Todesfall im Spital. -/
structure Todesfall where
  oeffentlich : Bool
  /-- Gesundheitsbehörde oder Strafjustiz hat die Obduktion angeordnet. -/
  angeordnet : Bool
  /-- Obduktion erforderlich, weil die Diagnose unklar ist oder operiert wurde. -/
  unklarOderOperiert : Wertung
  /-- Obduktion aus einem anderen öffentlichen oder wissenschaftlichen Interesse erforderlich. -/
  anderesInteresse : Wertung
  /-- Der Verstorbene hat zu Lebzeiten zugestimmt. -/
  selbstZugestimmt : Bool
  /-- Die nächsten Angehörigen stimmen zu. -/
  angehoerigeStimmenZu : Bool
  deriving DecidableEq, Repr

/-- Ergebnis für die Obduktion. -/
inductive Obduktion where
  | muss
  | darf
  | darfNicht
  /-- Nach §§ 25 und 40 nicht zu entscheiden. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 25 Abs 1 und 2, 40 Abs 1 lit b: Ist zu obduzieren?
    * @key 10010285/p25/abs1
    * @key 10010285/p25/abs2
    * @key 10010285/p40/abs1/litb/satz1 -/
def obduktion (t : Todesfall) : Obduktion :=
  let andererGrund := oder (ofBool t.angeordnet) t.anderesInteresse
  match oder t.unklarOderOperiert (if t.oeffentlich then andererGrund else .nein) with
  | .ja => .muss
  | grund =>
    if t.selbstZugestimmt || t.angehoerigeStimmenZu then .darf
    else if grund = .nein && (t.oeffentlich || andererGrund = .nein) then .darfNicht
    else .offen

/-- **Obduktion im öffentlichen Spital:** Ohne Zustimmung geht es, wenn eine Behörde sie anordnet oder wenn sie wegen einer unklaren Diagnose, einer Operation oder eines anderen öffentlichen oder wissenschaftlichen Interesses erforderlich ist. Sonst muss der Verstorbene oder die Familie zugestimmt haben. -/
theorem obduktion_oeffentlich :
    obduktion ⟨true, false, .ja, .nein, false, false⟩ = .muss ∧ obduktion ⟨true, true, .nein, .nein, false, false⟩ = .muss ∧ obduktion ⟨true, false, .nein, .ja, false, false⟩ = .muss ∧
    obduktion ⟨true, false, .nein, .nein, true, false⟩ = .darf ∧ obduktion ⟨true, false, .nein, .nein, false, true⟩ = .darf ∧ obduktion ⟨true, false, .nein, .nein, false, false⟩ = .darfNicht ∧
    obduktion ⟨true, false, .offen, .nein, false, false⟩ = .offen := by decide

/-- **Obduktion im Privatspital:** Auch dort geht es ohne Zustimmung, wenn die Obduktion wegen einer unklaren Diagnose oder einer Operation erforderlich ist. Bei anderen Gründen sagt das Gesetz ohne Zustimmung nichts Klares. -/
theorem obduktion_privat :
    obduktion ⟨false, false, .ja, .nein, false, false⟩ = .muss ∧ obduktion ⟨false, true, .nein, .nein, false, false⟩ = .offen ∧ obduktion ⟨false, false, .nein, .ja, false, false⟩ = .offen ∧
    obduktion ⟨false, true, .nein, .nein, false, true⟩ = .darf ∧ obduktion ⟨false, false, .nein, .nein, false, false⟩ = .darfNicht := by decide

/-- § 25 Abs 3: Genügt es, wenn das Spital die Niederschrift über die Obduktion so viele Jahre aufhebt? Sie gehört zur Krankengeschichte, daher gilt § 10 Abs 1 Z 3.
    * @key 10010285/p25/abs3 -/
def niederschriftLangeGenug (jahre : Nat) : Bool := Krankengeschichte.fristZulaessig .krankengeschichte jahre

/-- **Niederschrift über die Obduktion:** Das Spital hebt sie mindestens 30 Jahre auf. -/
theorem niederschrift_dreissig_jahre : niederschriftLangeGenug 30 = true ∧ niederschriftLangeGenug 29 = false := by decide

end AustrianLawLean.KAKuG.Spitalsaufenthalt
