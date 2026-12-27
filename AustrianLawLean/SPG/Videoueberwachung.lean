import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Darf die Polizei mich filmen, und wann muss sie das löschen? (§ 53 Abs 5, § 54 Abs 5, 6, 7, 7a, 8 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 53 (`NOR40271546`) in Kraft ab 30. September 2025, § 54 (`NOR40263021`) in Kraft ab 23. Juli 2024.

* **Große Menschenmenge:** Filmen darf die Polizei, wenn gefährliche Angriffe auf Leben, Gesundheit oder Eigentum zu befürchten sind.
* **Öffentliche Orte:** Dort braucht sie bestimmte Tatsachen, zum Beispiel frühere Angriffe.
* **Ankündigen:** Sie muss vorher so darauf hinweisen, dass es möglichst viele erfahren.
* **Löschen:** An öffentlichen Orten nach längstens 48 Stunden, außer die Bilder werden zur Verfolgung einer Straftat gebraucht.
* **Kameras anderer:** Verkehrsbetriebe und Ämter müssen Aufnahmen auf Verlangen herausgeben, andere Private können das freiwillig tun.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 53 und 54 SPG. Zur Videoüberwachung nach § 53 Abs 5 und § 54 Abs 5 bis 8 fand sich keine Entscheidung.

## Befunde

* **Bei Versammlungen und Fußballspielen fehlt die Frist von 48 Stunden** (`spg_video_loeschen`): § 54 Abs 6, 7 und 7a nennen sie, Abs 5 für Zusammenkünfte nicht. Dort gilt nur die allgemeine Regel des § 63: löschen, sobald die Daten nicht mehr benötigt werden.
* **Bilder von Zusammenkünften für mehr Zwecke** (`spg_video_zwecke`): Sie dürfen auch zur Verfolgung bestimmter Verwaltungsübertretungen dienen. Bei den anderen Kameras steht das nicht.
* **Herausgeben und nicht löschen** (`spg_video_fremde`): Wer zur Herausgabe verpflichtet ist, darf die Bilder ab Kenntnis vom Verlangen nicht mehr löschen.

## Auslegung

* **Versorgungsauftrag:** Unter private Betreiber mit öffentlichem Versorgungsauftrag fallen nach dem Modell etwa Verkehrsbetriebe. Ein Geschäft mit eigener Kamera gehört nicht dazu.
* **Herausgabe nach anderen Gesetzen:** `mussHerausgeben` antwortet nur für § 53 Abs 5. Die Sicherstellung nach der StPO bleibt daneben möglich.
* **Übertragung ohne Aufzeichnung:** § 54 Abs 8 nennt keine Ankündigung. Das Modell sagt nicht, ob sie trotzdem nötig ist.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Alle Bestimmungen zusammen gelten so seit 30. September 2025; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* Die Prüfung durch den Rechtsschutzbeauftragten (§ 91c SPG); siehe `SPG.Rechtsschutzbeauftragter`.
* Körperkameras (§ 13a SPG, `SPG/Aufzeichnungen`) und verdecktes Filmen (`SPG/VerdeckteErmittlung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 53 Abs 5, 54 Abs 5, 6, 7, 7a, 8 SPG | `spg_video_erlaubt`, `spg_video_zwecke`, `spg_video_loeschen`, `spg_video_echtzeit`, `spg_video_fremde`

namespace AustrianLawLean.SPG.Videoueberwachung

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Wo und warum die Polizei filmt. Gefährliche Angriffe meint jeweils solche gegen Leben, Gesundheit oder Eigentum von Menschen. -/
inductive Anlass where
  /-- § 54 Abs 5: Zusammenkunft zahlreicher Menschen. `angriffeZuBefuerchten`: dabei oder im Zusammenhang damit. -/
  | zusammenkunft (angriffeZuBefuerchten : Wertung)
  /-- § 54 Abs 6: öffentlicher Ort. `tatsachen`: Bestimmte Tatsachen, insbesondere frühere Angriffe, lassen Angriffe befürchten. -/
  | oeffentlicherOrt (tatsachen : Wertung)
  /-- § 54 Abs 7: Veranstaltung mit besonders geschützten Staatsgästen am Ort oder gleich daneben. `zeitnah`: in unmittelbarem zeitlichen Zusammenhang. -/
  | staatsgaeste (gefaehrdungssituation zeitnah : Wertung)
  /-- § 54 Abs 7a: Objekt, das Österreich völkerrechtlich besonders schützen muss. `erforderlich`: nach einer ortsbezogenen Risikoanalyse. `begrenzt`: auf den unbedingt notwendigen Bereich beschränkt. -/
  | geschuetztesObjekt (erforderlich begrenzt : Wertung)
  deriving DecidableEq, Repr

/-- § 54 Abs 5, 6, 7 und 7a: Darf die Polizei mit Aufzeichnung filmen? `angekuendigt`: so, dass es ein möglichst weiter Kreis erfährt.
    * @key p54/abs5/satz1
    * @key p54/abs6/satz1
    * @key p54/abs6/satz2
    * @key p54/abs7/satz1
    * @key p54/abs7/satz2
    * @key p54/abs7a/satz1
    * @key p54/abs7a/satz2 -/
def Anlass.darfFilmen (angekuendigt : Wertung) : Anlass → Wertung
  | .zusammenkunft w | .oeffentlicherOrt w => und w angekuendigt
  | .staatsgaeste g z => und (und g z) angekuendigt
  | .geschuetztesObjekt e b => und (und e b) angekuendigt

/-- Wofür die Bilder später noch verwendet werden. -/
inductive Zweck where
  /-- Abwehr gefährlicher Angriffe. -/
  | angriffAbwehren
  /-- Aufklärung oder Verfolgung gefährlicher Angriffe. -/
  | angriffAufklaeren
  | kriminelleVerbindungAbwehren
  | fahndung
  /-- Verwaltungsübertretungen, die § 54 Abs 5 nennt: Sicherheitsverwaltung, Verbreiten nationalsozialistischen Gedankenguts, verbotene Abzeichen und Symbole. -/
  | verwaltungsuebertretung
  deriving DecidableEq, Repr

/-- § 54 Abs 5 bis 7a, jeweils vorletzter oder letzter Satz: Nennt das Gesetz diesen weiteren Zweck?
    * @key p54/abs5/satz2
    * @key p54/abs6/satz3
    * @key p54/abs7/satz3
    * @key p54/abs7a/satz3 -/
def Anlass.weitererZweck : Anlass → Zweck → Bool
  | _, .angriffAbwehren | _, .angriffAufklaeren => true
  | .staatsgaeste .., .kriminelleVerbindungAbwehren => true
  | _, .kriminelleVerbindungAbwehren => false
  | .zusammenkunft _, .fahndung => false
  | _, .fahndung => true
  | .zusammenkunft _, .verwaltungsuebertretung => true
  | _, .verwaltungsuebertretung => false

/-- § 54 Abs 6, 7 und 7a: So viele Stunden dürfen Bilder höchstens bleiben, die niemand zur Verfolgung braucht. `none`: Das Gesetz nennt keine Frist in Stunden. -/
def Anlass.hoechstensStunden : Anlass → Option Nat
  | .zusammenkunft _ => none
  | _ => some 48

/-- Muss die Polizei die Bilder jetzt löschen? `fuerVerfolgungNoetig`: zur weiteren Verfolgung wegen des Verdachts einer strafbaren Handlung. `nochBenoetigt`: für die Aufgabe, für die sie aufgenommen wurden (§ 63 Abs 1).
    * @key p54/abs6/satz4
    * @key p54/abs7/satz4
    * @key p54/abs7a/satz4 -/
def Anlass.mussLoeschen (a : Anlass) (stunden : Nat) (fuerVerfolgungNoetig nochBenoetigt : Wertung) : Wertung :=
  und (nicht fuerVerfolgungNoetig) (oder (nicht nochBenoetigt) (match a.hoechstensStunden with
    | some h => ofBool (h < stunden)
    | none => nein))

/-- § 54 Abs 8: Darf die Polizei Bilder live übertragen, ohne sie aufzuzeichnen?
    * @key p54/abs8 -/
def darfLiveUebertragen (darfAufzeichnen fuerAufgabeErforderlich fuerStreifeErforderlich : Wertung) : Wertung :=
  oder darfAufzeichnen (oder fuerAufgabeErforderlich fuerStreifeErforderlich)

/-- Wem die Kamera gehört. -/
inductive Betreiber where
  /-- Zum Beispiel eine Gemeinde. -/
  | oeffentlich
  /-- Privates Unternehmen mit öffentlichem Versorgungsauftrag, zum Beispiel ein Verkehrsbetrieb. -/
  | privatMitVersorgungsauftrag
  /-- Zum Beispiel ein Geschäft oder ein Wohnhaus. -/
  | privat
  deriving DecidableEq, Repr

/-- § 53 Abs 5 Satz 3: Muss der Betreiber die Aufnahmen auf Verlangen herausgeben? `oeffentlicherOrt`: Die Kamera überwacht zulässigerweise einen öffentlichen Ort. `einzelfall`: im Einzelfall zur Vorbeugung oder Abwehr von Angriffen, zur Abwehr krimineller Verbindungen oder zur Fahndung.
    * @key p53/abs5/satz3 -/
def Betreiber.mussHerausgeben (oeffentlicherOrt einzelfall : Bool) : Betreiber → Bool
  | .privat => false
  | _ => oeffentlicherOrt && einzelfall

/-- § 53 Abs 5 Satz 4: Darf er die verlangten Aufnahmen noch löschen? `none`: Dieser Satz sagt dazu nichts.
    * @key p53/abs5/satz4 -/
def Betreiber.darfNochLoeschen (b : Betreiber) (oeffentlicherOrt einzelfall kenntVerlangen : Bool) : Option Bool :=
  if b.mussHerausgeben oeffentlicherOrt einzelfall && kenntVerlangen then some false else none

/-- § 53 Abs 5 Satz 1, 2 und 5: Darf die Polizei fremde Aufnahmen verarbeiten? `rechtmaessigAufgenommen`: Der Betreiber hat sie rechtmäßig aufgenommen. `uebergeben`: freiwillig übermittelt oder nach Satz 3 herausgegeben. `nichtoeffentlich`: Sie zeigen nichtöffentliches Verhalten.
    * @key p53/abs5/satz1
    * @key p53/abs5/satz2
    * @key p53/abs5/satz5 -/
def darfFremdeVerarbeiten (zweckNachAbs1 rechtmaessigAufgenommen : Wertung) (uebergeben : Bool) (nichtoeffentlich verhaeltnismaessig : Wertung) : Wertung :=
  und (und zweckNachAbs1 rechtmaessigAufgenommen) (und (ofBool uebergeben) (und (nicht nichtoeffentlich) verhaeltnismaessig))

/-- Ohne Anlass oder ohne Ankündigung darf die Polizei nicht aufzeichnen. -/
theorem spg_video_erlaubt :
    (Anlass.zusammenkunft ja).darfFilmen ja = ja ∧ (Anlass.zusammenkunft nein).darfFilmen ja = nein ∧ (Anlass.zusammenkunft ja).darfFilmen nein = nein ∧
    (Anlass.oeffentlicherOrt ja).darfFilmen ja = ja ∧ (Anlass.oeffentlicherOrt nein).darfFilmen ja = nein ∧ (Anlass.oeffentlicherOrt ja).darfFilmen nein = nein ∧
    (Anlass.staatsgaeste ja ja).darfFilmen ja = ja ∧ (Anlass.staatsgaeste nein ja).darfFilmen ja = nein ∧ (Anlass.staatsgaeste ja nein).darfFilmen ja = nein ∧ (Anlass.staatsgaeste ja ja).darfFilmen nein = nein ∧
    (Anlass.geschuetztesObjekt ja ja).darfFilmen ja = ja ∧ (Anlass.geschuetztesObjekt nein ja).darfFilmen ja = nein ∧ (Anlass.geschuetztesObjekt ja nein).darfFilmen ja = nein ∧
    (Anlass.geschuetztesObjekt ja ja).darfFilmen nein = nein ∧ (Anlass.oeffentlicherOrt offen).darfFilmen ja = offen := by
  decide

/-- Befund: Bilder von Zusammenkünften dürfen auch bestimmten Verwaltungsstrafen dienen, dafür nennt das Gesetz dort keine Fahndung. -/
theorem spg_video_zwecke :
    (Anlass.zusammenkunft ja).weitererZweck .verwaltungsuebertretung = true ∧ (Anlass.zusammenkunft ja).weitererZweck .fahndung = false ∧ (Anlass.zusammenkunft ja).weitererZweck .angriffAufklaeren = true ∧
    (Anlass.zusammenkunft ja).weitererZweck .angriffAbwehren = true ∧ (Anlass.zusammenkunft ja).weitererZweck .kriminelleVerbindungAbwehren = false ∧
    (Anlass.oeffentlicherOrt ja).weitererZweck .verwaltungsuebertretung = false ∧ (Anlass.oeffentlicherOrt ja).weitererZweck .fahndung = true ∧ (Anlass.oeffentlicherOrt ja).weitererZweck .kriminelleVerbindungAbwehren = false ∧
    (Anlass.staatsgaeste ja ja).weitererZweck .kriminelleVerbindungAbwehren = true ∧ (Anlass.staatsgaeste ja ja).weitererZweck .fahndung = true ∧ (Anlass.geschuetztesObjekt ja ja).weitererZweck .fahndung = true := by
  decide

/-- Befund: 48 Stunden an öffentlichen Orten; bei Zusammenkünften nennt § 54 keine Frist, dort zählt nur, ob die Bilder noch benötigt werden. -/
theorem spg_video_loeschen :
    (Anlass.oeffentlicherOrt ja).mussLoeschen 48 nein ja = nein ∧ (Anlass.oeffentlicherOrt ja).mussLoeschen 49 nein ja = ja ∧ (Anlass.oeffentlicherOrt ja).mussLoeschen 49 ja ja = nein ∧
    (Anlass.oeffentlicherOrt ja).mussLoeschen 10 nein nein = ja ∧ (Anlass.staatsgaeste ja ja).mussLoeschen 49 nein ja = ja ∧ (Anlass.geschuetztesObjekt ja ja).mussLoeschen 49 nein ja = ja ∧
    (Anlass.zusammenkunft ja).mussLoeschen 1000 nein ja = nein ∧ (Anlass.zusammenkunft ja).mussLoeschen 1000 nein offen = offen ∧ (Anlass.zusammenkunft ja).mussLoeschen 49 nein nein = ja := by
  decide

/-- Live übertragen ohne Aufzeichnung geht schon, wenn eine Aufgabe oder der Streifendienst es erfordert. -/
theorem spg_video_echtzeit :
    darfLiveUebertragen nein ja nein = ja ∧ darfLiveUebertragen nein nein ja = ja ∧ darfLiveUebertragen ja nein nein = ja ∧ darfLiveUebertragen nein nein nein = nein := by
  decide

/-- Befund: Ämter und Verkehrsbetriebe müssen Aufnahmen vom öffentlichen Raum herausgeben und dürfen sie ab Kenntnis nicht löschen; ein Geschäft kann sie freiwillig geben. -/
theorem spg_video_fremde :
    Betreiber.oeffentlich.mussHerausgeben true true = true ∧ Betreiber.privatMitVersorgungsauftrag.mussHerausgeben true true = true ∧ Betreiber.privat.mussHerausgeben true true = false ∧
    Betreiber.oeffentlich.mussHerausgeben false true = false ∧ Betreiber.oeffentlich.mussHerausgeben true false = false ∧
    Betreiber.oeffentlich.darfNochLoeschen true true true = some false ∧ Betreiber.oeffentlich.darfNochLoeschen true true false = none ∧ Betreiber.privat.darfNochLoeschen true true true = none ∧
    darfFremdeVerarbeiten ja ja true nein ja = ja ∧ darfFremdeVerarbeiten ja ja true ja ja = nein ∧ darfFremdeVerarbeiten ja nein true nein ja = nein ∧
    darfFremdeVerarbeiten ja ja false nein ja = nein ∧ darfFremdeVerarbeiten nein ja true nein ja = nein ∧ darfFremdeVerarbeiten ja ja true nein nein = nein := by
  decide

end AustrianLawLean.SPG.Videoueberwachung
