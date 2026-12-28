import AustrianLawLean.Grundlagen.Wertung

/-!
# Was eine Krankenanstalt ist (§§ 1, 2 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 1 (`NOR40143484`), § 2 (`NOR40221527`).

* **Spital, Ambulatorium, Pflegeanstalt:** Krankenanstalten sind Einrichtungen, die zum Untersuchen, Operieren, Behandeln, Entbinden, für künstliche Befruchtung oder für Organspenden bestimmt sind. Dazu kommen Anstalten, in denen chronisch Kranke ärztlich betreut und besonders gepflegt werden.
* **Pflegeheim:** Ein Heim ohne ärztliche Betreuung als Aufgabe ist keine Krankenanstalt.
* **Gruppenpraxis:** Sie ist keine Krankenanstalt. Eine Ordination, die wie ein Betrieb organisiert ist und eine Anstaltsordnung braucht, gilt dagegen nicht mehr als Ordination.
* **Ambulatorium:** Es behandelt nur Personen, die nicht im Spital aufgenommen werden müssen. Betten sind nur für kurze Zeit erlaubt. Hausbesuche im Einzugsgebiet sind zulässig.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 1 gilt in dieser Fassung seit 14. Dezember 2012, § 2 seit 22. März 2020. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §1` und `§2`. Vom OGH gab es keinen Treffer.

* **VwGH 12. 9. 2013, 2011/04/0184:** Pflegeeinrichtungen sind nur dann Krankenanstalten, wenn sie zur ärztlichen Betreuung und besonderen Pflege chronisch Kranker bestimmt sind.
* **VwGH 25. 5. 2022, Ra 2020/11/0007:** Die Einteilung in § 2 Abs 1 ist abschließend. Ambulatorien dürfen nur ambulant behandeln.
* **VwGH 30. 7. 2002, 98/14/0203:** Für ein Ambulatorium spricht, dass der Vertrag auch mit der Einrichtung besteht und eine Anstaltsordnung gilt. In einer Ordination ist der behandelnde Arzt dem Patienten gegenüber selbst verantwortlich.

## Zweifel

* **Große Gruppenpraxis:** § 2 Abs 2 lit e nimmt Gruppenpraxen aus. Ob eine sehr große trotzdem unter Abs 3 fällt, sagt das Gesetz nicht. `ordinationAusgeschlossen` gilt deshalb nur für Ordinationsstätten.
* **Einrichtung für COVID-19-Kranke:** Die Ausnahme gilt „für die Dauer der Pandemie“. Ein Datum nennt das Gesetz nicht, ob sie noch andauert, ist eine Eingabe.
* **Spital nur für Frauen oder nur für Männer:** Eine allgemeine Krankenanstalt ist es nicht. Ob es eine Sonderkrankenanstalt ist, hängt vom Zweck ab, das Ergebnis ist `offen`.
* **Hausbesuche außerhalb des Einzugsgebiets:** Das Gesetz erlaubt sie nur im Einzugsgebiet ausdrücklich, sonst ist das Ergebnis `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p1/t1/satz1: Überschrift.
* @nicht-modelliert 10010285/p2/abs1/satz1: Einleitung.
* @nicht-modelliert 10010285/p2/abs1/z4: Sanatorien, höhere Ansprüche an Verpflegung und Unterbringung.
* @nicht-modelliert 10010285/p2/abs4: Begriff der Medizinischen Universität.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 2 KAKuG: Was eine Krankenanstalt ist, Ausnahmen, Grenze zur Ordination, was ein Ambulatorium darf | `pflegeheim_ohne_arzt_keine_krankenanstalt`, `gruppenpraxis_keine_krankenanstalt`, `ambulatorium_nur_ambulant`

namespace AustrianLawLean.KAKuG.Begriffe

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Wozu die Einrichtung bestimmt ist. -/
inductive Zweck where
  /-- Gesundheitszustand durch Untersuchung feststellen und überwachen. -/
  | untersuchung
  | operation
  /-- Krankheiten durch Behandlung vorbeugen, bessern oder heilen. -/
  | behandlung
  | entbindung
  /-- Medizinische Fortpflanzungshilfe. -/
  | fortpflanzungshilfe
  /-- Organe für Transplantationen bereitstellen. -/
  | organspende
  /-- Betreuung chronisch Kranker: durch Ärzte und mit besonderer Pflege. -/
  | chronischKranke (aerztlicheBetreuung besonderePflege : Bool)
  | anderer
  deriving DecidableEq, Repr

/-- § 1: Macht dieser Zweck die Einrichtung zu einer Krankenanstalt?
    * @key 10010285/p1/abs1
    * @key 10010285/p1/abs2 -/
def zweckGenuegt : Zweck → Bool
  | .untersuchung | .operation | .behandlung | .entbindung | .fortpflanzungshilfe | .organspende => true
  | .chronischKranke arzt pflege => arzt && pflege
  | .anderer => false

/-- Einrichtungen, die § 2 Abs 2 ausnimmt. -/
inductive Sonderfall where
  /-- Anstalt für psychisch kranke oder entwöhnungsbedürftige Straftäter oder Krankenabteilung einer Justizanstalt. -/
  | justiz
  /-- Erste Hilfe in einem Betrieb. -/
  | ersteHilfeImBetrieb
  /-- Arbeitsmedizinisches Zentrum nach § 80 ASchG. -/
  | arbeitsmedizinischesZentrum
  /-- Behandlung mit einem ortsgebundenen Heilvorkommen, etwa Heilwasser, oder dessen Produkten. -/
  | heilvorkommen
  /-- Zusätzliche Therapien dazu. `ergaenztKurNachAnordnung`: Sie ergänzen die Kur und sind ärztlich angeordnet. `aufsichtGenuegt`: Nach dem Stand der Wissenschaft genügt die ärztliche Aufsicht über den Betrieb, um Schäden auszuschließen. -/
  | zusatztherapieZurKur (ergaenztKurNachAnordnung : Bool) (aufsichtGenuegt : Wertung)
  /-- Österreichische Agentur für Gesundheit und Ernährungssicherheit. -/
  | ages
  | gruppenpraxis
  /-- Medizinische Versorgung in einer Betreuungseinrichtung des Bundes für Asylwerber. -/
  | asylbetreuung
  /-- Versorgung von COVID-19-Kranken und Verdachtsfällen. -/
  | covid (pandemieDauertAn : Wertung)
  /-- Kein Fall des § 2 Abs 2. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 2 Abs 2: Ist die Einrichtung ausgenommen?
    * @key 10010285/p2/abs2 -/
def ausgenommen : Sonderfall → Wertung
  | .justiz | .ersteHilfeImBetrieb | .arbeitsmedizinischesZentrum | .heilvorkommen | .ages | .gruppenpraxis | .asylbetreuung => .ja
  | .zusatztherapieZurKur ergaenzt aufsicht => und (ofBool ergaenzt) aufsicht
  | .covid p => p
  | .keiner => .nein

/-- §§ 1 und 2 Abs 2: Ist die Einrichtung eine Krankenanstalt? Ein passender Zweck genügt. -/
def istKrankenanstalt (zwecke : List Zweck) (s : Sonderfall) : Wertung :=
  und (ofBool (zwecke.any zweckGenuegt)) (nicht (ausgenommen s))

/-- § 2 Abs 3: Gilt eine ärztliche oder zahnärztliche Einrichtung nicht mehr als Ordination, sondern unterliegt sie dem Krankenanstaltenrecht? `mehrereGleichzeitig`: Mehrere Personen können zugleich behandelt werden. `angestellte`: Vor allem Angehörige von Gesundheitsberufen sind angestellt. `anstaltsordnungNoetig`: Arbeitsteilung und Menge der Leistungen erfordern eine Anstaltsordnung.
    * @key 10010285/p2/abs3 -/
def ordinationAusgeschlossen (mehrereGleichzeitig angestellte : Bool) (anstaltsordnungNoetig : Wertung) : Wertung :=
  und (ofBool (mehrereGleichzeitig && angestellte)) anstaltsordnungNoetig

/-- Wen die Anstalt behandelt. `true` heißt: nur einen Teil davon. -/
structure Einschraenkung where
  geschlecht : Bool
  alter : Bool
  krankheiten : Bool
  /-- Nur für bestimmte Zwecke, etwa Rehabilitation. -/
  zwecke : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 1: Ist es nach dem Personenkreis eine allgemeine Krankenanstalt?
    * @key 10010285/p2/abs1/z1 -/
def allgemeine (e : Einschraenkung) : Bool := !e.geschlecht && !e.alter && !e.krankheiten && !e.zwecke

/-- § 2 Abs 1 Z 2: Ist es nach dem Personenkreis eine Sonderkrankenanstalt? Eine Beschränkung nur auf ein Geschlecht nennt die Bestimmung nicht.
    * @key 10010285/p2/abs1/z2 -/
def sonder (e : Einschraenkung) : Wertung :=
  if e.alter || e.krankheiten || e.zwecke then .ja else if e.geschlecht then .offen else .nein

/-- § 2 Abs 1 Z 3 und § 1 Abs 2: Ist es eine Pflegeanstalt für chronisch Kranke? Nur, wenn die Kranken ärztliche Betreuung und besondere Pflege brauchen.
    * @key 10010285/p2/abs1/z3 -/
def pflegeanstalt (chronischKrank brauchtArzt brauchtBesonderePflege : Bool) : Bool :=
  chronischKrank && brauchtArzt && brauchtBesonderePflege

/-- § 2 Abs 1 Z 6: Ist es eine militärische Krankenanstalt? `unmittelbarUndUeberwiegend`: Sie hängt unmittelbar und überwiegend mit den Aufgaben des Bundesheeres zusammen.
    * @key 10010285/p2/abs1/z6 -/
def militaerisch (vomBundBetrieben : Bool) (unmittelbarUndUeberwiegend : Wertung) : Wertung :=
  und (ofBool vomBundBetrieben) unmittelbarUndUeberwiegend

/-- Was ein Ambulatorium tun will. -/
inductive Leistung where
  /-- Untersuchung oder Behandlung ohne Aufnahme. -/
  | ambulant
  | hausbesuch (imEinzugsgebiet : Bool)
  /-- Kurz in einem Bett bleiben. `unentbehrlich`: Das ist für die ambulante Behandlung unentbehrlich. `bettenzahlAngemessen`: Die Zahl der Betten ist angemessen. -/
  | kurzInsBett (unentbehrlich bettenzahlAngemessen : Wertung)
  /-- Behandlung einer Person, die in Anstaltspflege aufgenommen werden muss. -/
  | stationaer
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 5: Gehört das zu den Aufgaben eines selbständigen Ambulatoriums?
    * @key 10010285/p2/abs1/z5 -/
def ambulatoriumDarf : Leistung → Wertung
  | .ambulant => .ja
  | .hausbesuch imGebiet => if imGebiet then .ja else .offen
  | .kurzInsBett unentbehrlich angemessen => und unentbehrlich angemessen
  | .stationaer => .nein

/-- **Pflegeheim:** Ohne ärztliche Betreuung als Aufgabe ist es keine Krankenanstalt. Mit ärztlicher Betreuung und besonderer Pflege chronisch Kranker schon. -/
theorem pflegeheim_ohne_arzt_keine_krankenanstalt :
    istKrankenanstalt [.chronischKranke false true] .keiner = .nein ∧ istKrankenanstalt [.chronischKranke true false] .keiner = .nein ∧ istKrankenanstalt [.chronischKranke true true] .keiner = .ja := by decide

/-- **Ein Zweck genügt:** Auch ein Haus nur für Entbindungen ist eine Krankenanstalt. -/
theorem ein_zweck_genuegt :
    [Zweck.untersuchung, .operation, .behandlung, .entbindung, .fortpflanzungshilfe, .organspende].all (fun z => istKrankenanstalt [z] .keiner == .ja) = true ∧
    istKrankenanstalt [.anderer] .keiner = .nein ∧ istKrankenanstalt [.anderer, .entbindung] .keiner = .ja ∧ istKrankenanstalt [] .keiner = .nein := by decide

/-- **Gruppenpraxis und andere Ausnahmen:** Sie sind keine Krankenanstalten, auch wenn dort behandelt wird. -/
theorem gruppenpraxis_keine_krankenanstalt :
    [Sonderfall.justiz, .ersteHilfeImBetrieb, .arbeitsmedizinischesZentrum, .heilvorkommen, .ages, .gruppenpraxis, .asylbetreuung].all (fun s => istKrankenanstalt [.behandlung] s == .nein) = true := by decide

/-- **Therapien bei der Kur:** Sie bleiben nur ausgenommen, wenn sie die Kur auf ärztliche Anordnung ergänzen und die Aufsicht über den Betrieb für die Sicherheit genügt. -/
theorem zusatztherapie_nur_wenn_aufsicht_genuegt :
    istKrankenanstalt [.behandlung] (.zusatztherapieZurKur true .ja) = .nein ∧ istKrankenanstalt [.behandlung] (.zusatztherapieZurKur true .nein) = .ja ∧ istKrankenanstalt [.behandlung] (.zusatztherapieZurKur false .ja) = .ja ∧
    istKrankenanstalt [.behandlung] (.covid .offen) = .offen ∧ istKrankenanstalt [.behandlung] (.covid .nein) = .ja := by decide

/-- **Ordination oder Ambulatorium:** Entscheidend ist, ob die Organisation eine Anstaltsordnung erfordert. Angestellte allein genügen nicht. -/
theorem ordination_oder_ambulatorium :
    ordinationAusgeschlossen true true .ja = .ja ∧ ordinationAusgeschlossen true true .nein = .nein ∧ ordinationAusgeschlossen true true .offen = .offen ∧ ordinationAusgeschlossen false true .ja = .nein ∧ ordinationAusgeschlossen true false .ja = .nein := by decide

/-- **Allgemein oder Sonderkrankenanstalt:** Ein Kinderspital ist eine Sonderkrankenanstalt. -/
theorem kinderspital_ist_sonderkrankenanstalt :
    allgemeine ⟨false, false, false, false⟩ = true ∧ sonder ⟨false, false, false, false⟩ = .nein ∧ allgemeine ⟨false, true, false, false⟩ = false ∧ sonder ⟨false, true, false, false⟩ = .ja ∧
    sonder ⟨false, false, true, false⟩ = .ja ∧ sonder ⟨false, false, false, true⟩ = .ja ∧ allgemeine ⟨false, false, true, false⟩ = false ∧ allgemeine ⟨false, false, false, true⟩ = false ∧
    allgemeine ⟨true, false, false, false⟩ = false ∧ sonder ⟨true, false, false, false⟩ = .offen := by decide

/-- **Pflegeanstalt und Heeresspital:** Beide haben eigene Voraussetzungen. -/
theorem pflegeanstalt_und_heeresspital :
    pflegeanstalt true true true = true ∧ pflegeanstalt false true true = false ∧ pflegeanstalt true false true = false ∧ pflegeanstalt true true false = false ∧
    militaerisch true .ja = .ja ∧ militaerisch true .nein = .nein ∧ militaerisch false .ja = .nein := by decide

/-- **Ambulatorium:** Es behandelt nur ambulant. Betten sind nur erlaubt, wenn man sie für die ambulante Behandlung kurz braucht. -/
theorem ambulatorium_nur_ambulant :
    ambulatoriumDarf .ambulant = .ja ∧ ambulatoriumDarf .stationaer = .nein ∧ ambulatoriumDarf (.kurzInsBett .ja .ja) = .ja ∧ ambulatoriumDarf (.kurzInsBett .nein .ja) = .nein ∧ ambulatoriumDarf (.kurzInsBett .ja .nein) = .nein ∧
    ambulatoriumDarf (.hausbesuch true) = .ja ∧ ambulatoriumDarf (.hausbesuch false) = .offen := by decide

end AustrianLawLean.KAKuG.Begriffe
