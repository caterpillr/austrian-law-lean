import AustrianLawLean.KAKuG.Versorgungsstufen

/-!
# Anstaltsordnung, Notaufnahme, Tages- und Wochenstation (§ 6 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 6 (`NOR40211921`).

* **Hausordnung des Spitals:** Die Anstaltsordnung regelt den inneren Betrieb. Die Landesregierung muss sie genehmigen. Patienten müssen lesen können, was sie über Verhalten und Rauchen, Aufgaben und Betriebsform des Hauses sagt.
* **Notfallstation:** Dort darf man höchstens 36 Stunden liegen. Dann folgt eine andere Station oder die Entlassung.
* **Zentrale Erstversorgung:** Zuerst wird die Dringlichkeit festgestellt. Wenn nötig, kann man bis zu 24 Stunden beobachtet werden.
* **Tagesstation und Wochenstation:** Auf der Tagesstation wird man am selben Tag aufgenommen und entlassen, auf der Wochenstation innerhalb der bewilligten Betriebszeit.
* **Schwangerschaftsabbruch:** Die Anstaltsordnung darf einen straflosen Abbruch nicht verbieten. Sie darf auch niemanden benachteiligen, der daran nicht mitwirken will.
* **Assistenzhunde:** Das Spital legt Bereiche fest, in die sie aus hygienischen Gründen nicht mitdürfen. Zu anderen Bereichen sagt § 6 nichts.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 6 gilt in dieser Fassung seit 16. Jänner 2019. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §6`. Eine dritte Entscheidung betrifft die Finanzierung von Privatspitälern.

* **VfGH 7. 3. 2024, V5/2022:** Die Anstaltsordnung eines Tiroler Spitals ist keine Verordnung. Der VfGH hat den Antrag, Teile davon aufzuheben, deshalb zurückgewiesen.
* **OGH RS0130551 (19. 11. 2015, 7 Ob 169/15a):** Eine fachübergreifende Station für Demenzkranke in Oberösterreich war eine psychiatrische Abteilung. Deshalb galt dort das Unterbringungsgesetz.

## Zweifel

* **Assistenzhund außerhalb der festgelegten Bereiche:** § 6 sagt nicht ausdrücklich, dass er dort mitdarf. Das Ergebnis ist `offen`. Andere Gesetze, etwa das Bundes-Behindertengleichstellungsgesetz, sind hier nicht geprüft.
* **Nach 36 oder 24 Stunden:** Das Gesetz sagt nicht, was gilt, wenn die Zeit überschritten wird.

## Nicht modelliert

* @nicht-modelliert 10010285/p6/abs1/satz1: Zweck der Anstaltsordnung.
* @nicht-modelliert 10010285/p6/abs1/satz2: Auftrag an die Länder, Einleitung.
* @nicht-modelliert 10010285/p6/abs2/satz1: Größe der Stationen („überschaubar“), keine Zahl.
* @nicht-modelliert 10010285/p6/abs2/satz2: Zuordnung zu einer Abteilung, organisatorische Vorkehrung.
* @nicht-modelliert 10010285/p6/abs4: Forschung und Lehre, Anhörung der Universität.
* @nicht-modelliert 10010285/p6/abs5: Genehmigung jeder Anstaltsordnung und jeder Änderung. Sie ist immer nötig, was ohne sie gilt, sagt das Gesetz nicht.
* @nicht-modelliert 10010285/p6/abs6/satz1: Auflage für das Personal.
* @nicht-modelliert 10010285/p6/abs7/satz1: Einleitung.
* @nicht-modelliert 10010285/p6/abs7/z1: fachübergreifende Bereiche, organisatorische Vorkehrung.
* @nicht-modelliert 10010285/p6/abs7/z2/satz2: fachspezifisch oder fachübergreifend.
* @nicht-modelliert 10010285/p6/abs7/z3/satz2: Leistungsspektrum der Tagesstation, medizinische Beurteilung.
* @nicht-modelliert 10010285/p6/abs7/z3/satz3: fachspezifisch oder fachübergreifend.
* @nicht-modelliert 10010285/p6/abs7/z5/satz1: Einleitung.
* @nicht-modelliert 10010285/p6/abs7/z5/lita: Arten der Ambulanz.
* @nicht-modelliert 10010285/p6/abs7/z5/litb: Akut- und Termin-Ambulanz.
* @nicht-modelliert 10010285/p6/abs7/z6/satz1: Umfang der Erstversorgung, medizinische Beurteilung.
* @nicht-modelliert 10010285/p6/abs7/z6/satz2: Einleitung.
* @nicht-modelliert 10010285/p6/abs7/z6/lita: Abstimmung mit den Fachabteilungen.
* @nicht-modelliert 10010285/p6/abs7/z6/litb: Reihenfolge der Behandlung nach Dringlichkeit, medizinische Beurteilung.
* @nicht-modelliert 10010285/p6/abs7/z6/litd: Aufnahme oder Weiterleitung, medizinische Beurteilung. Zur Aufnahme siehe `KAKuG/Aufnahme.lean`.
* @nicht-modelliert 10010285/p6/abs7/z6/litf: Anschluss einer Aufnahmestation.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 6 KAKuG, VfGH V5/2022, OGH RS0130551: Anstaltsordnung, Notfallstation 36 Stunden, Erstversorgung, Tages- und Wochenstation, Assistenzhunde | `notfallstation_36_stunden`, `kein_verbot_des_schwangerschaftsabbruchs`, `was_patienten_lesen_duerfen`

namespace AustrianLawLean.KAKuG.Betriebsformen

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Inhalte der Anstaltsordnung nach § 6 Abs 1 lit a bis i. -/
inductive Inhalt where
  /-- Aufgaben, Einrichtungen, Gliederung (lit a). -/
  | aufgaben
  /-- Grundzüge der Verwaltung und Betriebsform, etwa Tagesklinik (lit b). -/
  | betriebsform
  | leitungDerEinheiten
  /-- Dislozierte Wochenkliniken an Feiertagen (lit d). -/
  | feiertage
  | dienstpflichten
  /-- Verhalten von Patienten und Besuchern (lit f). -/
  | verhalten
  /-- Räume, in denen Rauchen gestattet ist (lit g). -/
  | rauchen
  /-- Verhältnis zu anderen Krankenanstalten (lit h). -/
  | zusammenarbeit
  /-- Bereiche ohne Assistenz- und Therapiehunde (lit i). -/
  | hunde
  deriving DecidableEq, Repr

/-- § 6 Abs 1 und Abs 6 Satz 2: Muss das Spital diesen Teil der Anstaltsordnung den Patienten zugänglich machen?
    * @key 10010285/p6/abs1/lita
    * @key 10010285/p6/abs1/litb
    * @key 10010285/p6/abs1/litc
    * @key 10010285/p6/abs1/litd
    * @key 10010285/p6/abs1/lite
    * @key 10010285/p6/abs1/litf
    * @key 10010285/p6/abs1/litg
    * @key 10010285/p6/abs1/lith
    * @key 10010285/p6/abs6/satz2 -/
def patientenZugaenglich : Inhalt → Bool
  | .aufgaben | .betriebsform | .verhalten | .rauchen => true
  | .leitungDerEinheiten | .feiertage | .dienstpflichten | .zusammenarbeit | .hunde => false

/-- § 6 Abs 1 lit i: Kann die Anstaltsordnung einen Assistenz- oder Therapiehund in diesem Bereich ausschließen?
    * @key 10010285/p6/abs1/liti -/
def hundAusschliessbar (bereichFestgelegt ausHygienischenGruenden : Bool) : Wertung :=
  if bereichFestgelegt && ausHygienischenGruenden then .ja else .offen

/-- Bestimmungen über den Schwangerschaftsabbruch. -/
inductive Klausel where
  | verbietetAbbruch
  /-- Verbietet dem Personal, daran mitzuwirken. -/
  | verbietetMitwirkung
  /-- Knüpft Nachteile daran, dass jemand den Abbruch oder die Mitwirkung verweigert. -/
  | nachteilBeiWeigerung
  deriving DecidableEq, Repr

/-- § 6 Abs 3: Darf die Anstaltsordnung das enthalten? `straflos`: Es geht um einen straflosen Schwangerschaftsabbruch. Zu anderen sagt der Absatz nichts.
    * @key 10010285/p6/abs3 -/
def klauselErlaubt (straflos : Bool) : Klausel → Wertung
  | .verbietetAbbruch | .verbietetMitwirkung | .nachteilBeiWeigerung => if straflos then .nein else .offen

/-- Wo jemand liegt. -/
inductive Station where
  /-- Fachübergreifende Aufnahme- oder Notfallstation. `akut`: Not- oder Akutfall. `anstaltsbeduerftig`: Es ist festgestellt, dass er ins Spital muss. -/
  | notfallstation (stunden : Nat) (akut anstaltsbeduerftig : Bool)
  /-- Beobachtung in der Zentralen Ambulanten Erstversorgung. -/
  | erstversorgung (stunden : Nat)
  | tagesstation (amSelbenTagEntlassen : Bool)
  /-- `entlassungInDerBetriebszeit`: Sie ist innerhalb der bewilligten Betriebszeit zu erwarten. -/
  | wochenstation (entlassungInDerBetriebszeit : Wertung)
  deriving DecidableEq, Repr

/-- § 6 Abs 7 Z 2, 3, 4 und 6: Ist diese Station für den Aufenthalt vorgesehen?
    * @key 10010285/p6/abs7/z2/satz1
    * @key 10010285/p6/abs7/z3/satz1
    * @key 10010285/p6/abs7/z4
    * @key 10010285/p6/abs7/z6/litc -/
def aufenthaltPasst : Station → Wertung
  | .notfallstation stunden akut anstaltsbeduerftig => ofBool (decide (stunden ≤ 36) && akut && anstaltsbeduerftig)
  | .erstversorgung stunden => ofBool (decide (stunden ≤ 24))
  | .tagesstation amSelbenTag => ofBool amSelbenTag
  | .wochenstation inDerBetriebszeit => inDerBetriebszeit

/-- § 6 Abs 7 Z 5 lit c: Ist eine Ambulanz für dieses Fach ausgeschlossen? `stationAmStandort`: Das Fach hat dort eine Station mit Betten. Sonst muss die Ambulanz zur Versorgung erforderlich, im regionalen Strukturplan (RSG) vorgesehen und an eine Abteilung an einem anderen Standort angebunden sein.
    * @key 10010285/p6/abs7/z5/litc -/
def ambulanzAusgeschlossen (stationAmStandort : Bool) (erforderlich : Wertung) (imStrukturplan : Bool) (anbindung : Versorgungsstufen.Fuehrung) : Wertung :=
  if stationAmStandort then .nein else nicht (und (ofBool imStrukturplan) (und erforderlich (Versorgungsstufen.fuehrungZulaessig anbindung)))

/-- § 6 Abs 7 Z 6 lit e: Darf eine Zentrale Ambulante Erstversorgung zu bestimmten Tageszeiten schließen? Der Buchstabe regelt nur eigenständig geführte Einrichtungen, sonst ist es `offen`. `andereUebernehmen`: Andere Einheiten des Spitals stellen die Erstversorgung dann sicher.
    * @key 10010285/p6/abs7/z6/lite -/
def erstversorgungDarfSchliessen (eigenstaendig andereUebernehmen : Bool) : Wertung :=
  if !eigenstaendig then .offen else ofBool andereUebernehmen

/-- **Anstaltsordnung lesen:** Zugänglich sein müssen die Teile über Aufgaben, Betriebsform, Verhalten und Rauchen. -/
theorem was_patienten_lesen_duerfen :
    [Inhalt.aufgaben, .betriebsform, .verhalten, .rauchen].all patientenZugaenglich = true ∧ [Inhalt.leitungDerEinheiten, .feiertage, .dienstpflichten, .zusammenarbeit, .hunde].any patientenZugaenglich = false := by decide

/-- **Assistenzhund:** § 6 sieht einen Ausschluss für festgelegte Bereiche aus hygienischen Gründen vor. Sonst ist es `offen`. -/
theorem assistenzhund_nur_wegen_hygiene :
    hundAusschliessbar true true = .ja ∧ hundAusschliessbar false true = .offen ∧ hundAusschliessbar true false = .offen := by decide

/-- **Schwangerschaftsabbruch:** Weder ein Verbot noch Nachteile bei einer Weigerung dürfen in der Anstaltsordnung stehen, wenn der Abbruch straflos ist. -/
theorem kein_verbot_des_schwangerschaftsabbruchs :
    [Klausel.verbietetAbbruch, .verbietetMitwirkung, .nachteilBeiWeigerung].map (klauselErlaubt true) = List.replicate 3 .nein ∧ klauselErlaubt false .verbietetAbbruch = .offen := by decide

/-- **Notfallstation:** 36 Stunden sind die Grenze, bei der Erstversorgung 24. -/
theorem notfallstation_36_stunden :
    aufenthaltPasst (.notfallstation 36 true true) = .ja ∧ aufenthaltPasst (.notfallstation 37 true true) = .nein ∧ aufenthaltPasst (.notfallstation 5 false true) = .nein ∧ aufenthaltPasst (.notfallstation 5 true false) = .nein ∧
    aufenthaltPasst (.erstversorgung 24) = .ja ∧ aufenthaltPasst (.erstversorgung 25) = .nein := by decide

/-- **Tages- und Wochenstation:** Wer über Nacht bleibt, gehört nicht auf die Tagesstation. -/
theorem tagesstation_ohne_nacht :
    aufenthaltPasst (.tagesstation true) = .ja ∧ aufenthaltPasst (.tagesstation false) = .nein ∧ aufenthaltPasst (.wochenstation .ja) = .ja ∧ aufenthaltPasst (.wochenstation .nein) = .nein := by decide

/-- **Ambulanz ohne eigene Station:** Sie braucht den Strukturplan, einen Bedarf und eine Abteilung desselben Fachs an einem anderen Standort. -/
theorem ambulanz_ohne_station :
    ambulanzAusgeschlossen true .nein false (.satellit .gleicherStandort false false) = .nein ∧ ambulanzAusgeschlossen false .ja true (.satellit .andererStandort true true) = .nein ∧
    ambulanzAusgeschlossen false .ja false (.satellit .andererStandort true true) = .ja ∧ ambulanzAusgeschlossen false .nein true (.satellit .andererStandort true true) = .ja ∧ ambulanzAusgeschlossen false .ja true (.satellit .gleicherStandort true true) = .ja ∧ ambulanzAusgeschlossen false .offen true (.satellit .andererStandort true true) = .offen := by decide

/-- **Erstversorgung in der Nacht geschlossen:** Eine eigenständige Erstversorgung darf das nur, wenn im Spital jemand anderer die Notfälle übernimmt. -/
theorem erstversorgung_nachts :
    erstversorgungDarfSchliessen true true = .ja ∧ erstversorgungDarfSchliessen true false = .nein ∧ erstversorgungDarfSchliessen false true = .offen ∧ erstversorgungDarfSchliessen false false = .offen := by decide

end AustrianLawLean.KAKuG.Betriebsformen
