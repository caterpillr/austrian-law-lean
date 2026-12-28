import AustrianLawLean.Grundlagen.Wertung

/-!
# Öffentliche und gemeinnützige Spitäler (§§ 10a, 14 bis 19, 21 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 10a (`NOR40258574`), § 14 (`NOR40134461`), § 15 (`NOR40211925`), § 16 (`NOR40060870`), § 17 (`NOR40015036`), § 18 (`NOR40211926`), § 19 (`NOR40211927`), § 21 (`NOR40112682`).

* **Öffentliches Spital:** Öffentlich ist ein Spital, wenn ihm das Land das Öffentlichkeitsrecht verliehen hat. Einen Anspruch darauf gibt es nicht. Nicht der Eigentümer entscheidet.
* **Gemeinnützig:** Das Spital darf keinen Gewinn bezwecken und muss alle aufnehmen, die eine Aufnahme brauchen, soweit es seine Einrichtungen erlauben. Höchstens ein Viertel der Betten darf für die Sonderklasse sein.
* **Sonderklasse:** Behandlung und Pflege richten sich auch dort nur nach dem Gesundheitszustand. Besser sein dürfen Zimmer und Essen.
* **Pflicht des Landes:** Jedes Land muss für Spitalspflege im eigenen Land sorgen, mit eigenen Spitälern oder durch Verträge.
* **Leitende Stellen:** In öffentlichen Spitälern sind sie öffentlich auszuschreiben.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 10a gilt in dieser Fassung seit 1. Jänner 2024, § 14 seit 30. Dezember 2011, §§ 15, 18 und 19 seit 16. Jänner 2019, § 16 seit 31. Dezember 2004, § 17 seit 10. Jänner 2001, § 21 seit 17. Dezember 2009. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §10a`, `§14` bis `§19` und `§21`. Weitere Treffer betreffen andere Fragen oder frühere Pläne.

* **VfGH 4. 3. 2010, B1119/09:** Private gemeinnützige Spitäler sind Mitglied der Wirtschaftskammer und zahlen Grundumlage. Öffentliche Spitäler sind es nicht, das ist sachlich gerechtfertigt.
* **VwGH 24. 7. 2013, 2011/11/0049:** Eine Wiener Privatklinik erfüllte eine der Voraussetzungen nicht. Gemeinnützig hätte sie nur nach einer Übergangsbestimmung im Wiener Gesetz sein können.

## Zweifel

* **„Zahl der für die Sonderklasse bestimmten Betten“:** Das Modell vergleicht sie mit allen Betten für die Anstaltspflege, die Sonderklasse eingeschlossen.
* **Personengesellschaften als Betreiber öffentlicher Spitäler:** § 15 nennt eine „Vereinigung von juristischen Personen“. Ob eine Gesellschaft, an der auch Menschen beteiligt sind, genügt, ist `offen`.
* **Einweisung ins Nachbarland:** § 18 sagt nur für Menschen aus dem Grenzgebiet, dass sie genügt. Ein Verbot für andere steht dort nicht, etwa für eine Behandlung, die es im eigenen Land nicht gibt. Das Ergebnis ist `offen`.
* **Angliederung, wenn der Plan eingehalten ist:** Der Verstoß gegen den Plan ist nur „insbesondere“ ein Grund zur Versagung. Ob es andere Gründe gibt, sagt das Landesgesetz, das Ergebnis ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p10a/abs1/satz2: Rahmen der Planung, Zielsteuerung und Strukturplan des Bundes.
* @nicht-modelliert 10010285/p10a/abs1/satz3: Grundsätze der Planung, zu berücksichtigen.
* @nicht-modelliert 10010285/p10a/abs2: Inhalt des Plans, Aufzählung ohne Bedingung für Patienten oder Betreiber.
* @nicht-modelliert 10010285/p10a/abs3: Betten je Standort, unverbindlich zur Information.
* @nicht-modelliert 10010285/p10a/abs4: Der regionale Strukturplan ist auf der Homepage des Landes zu veröffentlichen, Auftrag an die Länder.
* @nicht-modelliert 10010285/p16/abs2/satz1: Auftrag an die Länder, die Sonderklasse zu regeln.
* @nicht-modelliert 10010285/p18/abs1/satz2: Langzeitversorgung und künftige Entwicklung, zu berücksichtigen.
* @nicht-modelliert 10010285/p18/abs1/satz4: Anmerkung des RIS, kein Gesetzestext.
* @nicht-modelliert 10010285/p18/abs3: „zureichende Zahl“ an Betten der allgemeinen Klasse, keine Zahl.
* @nicht-modelliert 10010285/p18/abs4: Die Länder können Enteignungen vorsehen, reine Möglichkeit.
* @nicht-modelliert 10010285/p19/abs1/satz1: Auftrag an die Länder, Angliederungsverträge zu regeln.
* @nicht-modelliert 10010285/p21/abs1/satz2: „angemessene Frist“ für Bewerbungen, keine Zahl.
* @nicht-modelliert 10010285/p21/abs3: Auftrag an die Länder, Ablauf der Ausschreibung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 10a, 14 bis 19, 21 KAKuG: Öffentlichkeitsrecht, Gemeinnützigkeit, Sonderklasse höchstens ein Viertel der Betten, Pflicht des Landes, Ausschreibung | `oeffentlichkeitsrecht_ohne_anspruch`, `gemeinnuetzig_jedes_merkmal`, `sonderklasse_behandlung_gleich`

namespace AustrianLawLean.KAKuG.OeffentlicheSpitaeler

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Gemeinnützigkeit und Sonderklasse (§ 16) -/

/-- Merkmale eines gemeinnützigen Spitals nach § 16 Abs 1. -/
structure Spital where
  /-- Der Betrieb bezweckt keinen Gewinn (lit a). -/
  ohneGewinnabsicht : Wertung
  /-- Aufgenommen wird, wer es braucht, soweit die Einrichtungen es erlauben (lit b). -/
  nimmtAlleAuf : Wertung
  /-- Patienten bleiben, solange es ihr Zustand nach Ansicht des Arztes erfordert (lit c). -/
  bleibenSolangeNoetig : Wertung
  /-- Es zählt nur der Gesundheitszustand, abgesehen von Zimmer und Essen in der Sonderklasse (lit d). -/
  nurGesundheitszustand : Wertung
  /-- Gleiche Gebühren für gleiche Leistungen (lit e). -/
  gleicheGebuehren : Wertung
  /-- Das Personal darf kein Geld von Patienten oder Angehörigen nehmen, abgesehen von Honoraren nach §§ 27 und 46 (lit f). -/
  personalNimmtKeinGeld : Bool
  bettenSonderklasse : Nat
  /-- Alle Betten für die Anstaltspflege. -/
  bettenGesamt : Nat
  deriving DecidableEq, Repr

/-- § 16 Abs 1: Gilt das Spital als gemeinnützig?
    * @key 10010285/p16/abs1/satz1
    * @key 10010285/p16/abs1/lita
    * @key 10010285/p16/abs1/litb
    * @key 10010285/p16/abs1/litc
    * @key 10010285/p16/abs1/litd
    * @key 10010285/p16/abs1/lite
    * @key 10010285/p16/abs1/litf
    * @key 10010285/p16/abs1/litg -/
def gemeinnuetzig (s : Spital) : Wertung :=
  und (ofBool (s.personalNimmtKeinGeld && decide (4 * s.bettenSonderklasse ≤ s.bettenGesamt))) <|
  und s.ohneGewinnabsicht <| und s.nimmtAlleAuf <| und s.bleibenSolangeNoetig <| und s.nurGesundheitszustand s.gleicheGebuehren

/-- **Gemeinnützig:** Alle Merkmale müssen erfüllt sein. Bei 100 Betten dürfen höchstens 25 für die Sonderklasse sein. -/
theorem gemeinnuetzig_jedes_merkmal :
    gemeinnuetzig ⟨.ja, .ja, .ja, .ja, .ja, true, 25, 100⟩ = .ja ∧ gemeinnuetzig ⟨.ja, .ja, .ja, .ja, .ja, true, 26, 100⟩ = .nein ∧
    [Spital.mk .nein .ja .ja .ja .ja true 25 100, ⟨.ja, .nein, .ja, .ja, .ja, true, 25, 100⟩, ⟨.ja, .ja, .nein, .ja, .ja, true, 25, 100⟩, ⟨.ja, .ja, .ja, .nein, .ja, true, 25, 100⟩, ⟨.ja, .ja, .ja, .ja, .nein, true, 25, 100⟩, ⟨.ja, .ja, .ja, .ja, .ja, false, 25, 100⟩].all (fun s => gemeinnuetzig s == .nein) = true := by decide

/-- Worin sich die Sonderklasse unterscheiden könnte. -/
inductive Bereich where
  | behandlung
  | pflege
  | verpflegung
  /-- Zimmer und Ausstattung. -/
  | unterbringung
  deriving DecidableEq, Repr

/-- § 16 Abs 1 lit d und Abs 2 Satz 2: Darf ein gemeinnütziges Spital Patienten der Sonderklasse hier besser stellen?
    * @key 10010285/p16/abs2/satz2 -/
def sonderklasseDarfBesserSein : Bereich → Bool
  | .behandlung | .pflege => false
  | .verpflegung | .unterbringung => true

/-- **Sonderklasse:** besseres Zimmer und Essen ja, bessere Behandlung oder Pflege nein. -/
theorem sonderklasse_behandlung_gleich :
    [Bereich.behandlung, .pflege, .verpflegung, .unterbringung].map sonderklasseDarfBesserSein = [false, false, true, true] := by decide

/-! ## Öffentlichkeitsrecht (§§ 14, 15, 17) -/

/-- Art der Krankenanstalt nach § 2 Abs 1. -/
inductive Art where
  | allgemein
  | sonderkrankenanstalt
  | pflegeanstalt
  | sanatorium
  | ambulatorium
  | militaerisch
  deriving DecidableEq, Repr

/-- Wer das Haus verwaltet und betreibt. -/
inductive Betreiber where
  /-- Bund, Land oder Gemeinde. -/
  | gebietskoerperschaft
  /-- Andere Körperschaft öffentlichen Rechts, Stiftung, öffentlicher Fonds, andere juristische Person oder Vereinigung solcher Personen. -/
  | juristischePerson
  /-- Gesellschaft, an der auch Menschen beteiligt sind und die keine juristische Person ist. -/
  | gemischteGesellschaft
  /-- Einzelner Mensch. -/
  | mensch
  deriving DecidableEq, Repr

/-- § 14: Kann ein Haus dieser Art eine öffentliche Krankenanstalt sein?
    * @key 10010285/p14 -/
def kannOeffentlichSein : Art → Bool
  | .allgemein | .sonderkrankenanstalt | .pflegeanstalt => true
  | .sanatorium | .ambulatorium | .militaerisch => false

/-- § 15: Ist die Art des Betreibers zugelassen? -/
def betreiberPasst : Betreiber → Wertung
  | .gebietskoerperschaft | .juristischePerson => .ja
  | .gemischteGesellschaft => .offen
  | .mensch => .nein

/-- §§ 14 und 15: Darf das Land das Öffentlichkeitsrecht verleihen? `nein`: Es fehlt eine Voraussetzung. Sind alle erfüllt, ist es `offen`, denn das Land kann es verleihen, muss aber nicht. `plan`: Das Haus entspricht der Verordnung zum Strukturplan. `pflichtenUndBestand`: Erfüllung der Pflichten, Bestand und zweckmäßiger Betrieb sind gewährleistet. `mittel`: Die nötigen Mittel sind nachgewiesen, das zählt nur, wenn der Träger keine Gebietskörperschaft ist.
    * @key 10010285/p15/t1/satz1
    * @key 10010285/p15/t1/satz2
    * @key 10010285/p15/t1/satz3 -/
def oeffentlichkeitsrecht (a : Art) (b : Betreiber) (plan gemeinnuetzig pflichtenUndBestand : Wertung) (mittel : Bool) : Wertung :=
  und (ofBool (kannOeffentlichSein a && (mittel || b == .gebietskoerperschaft))) <| und (betreiberPasst b) <| und plan <| und gemeinnuetzig <| und pflichtenUndBestand .offen

/-- **Kein Anspruch:** Auch wenn alles erfüllt ist, muss das Land das Öffentlichkeitsrecht nicht verleihen. Fehlt etwas, darf es das nicht. -/
theorem oeffentlichkeitsrecht_ohne_anspruch :
    oeffentlichkeitsrecht .allgemein .gebietskoerperschaft .ja .ja .ja false = .offen ∧ oeffentlichkeitsrecht .allgemein .juristischePerson .ja .ja .ja true = .offen ∧ oeffentlichkeitsrecht .allgemein .juristischePerson .ja .ja .ja false = .nein ∧
    oeffentlichkeitsrecht .allgemein .gebietskoerperschaft .nein .ja .ja true = .nein ∧ oeffentlichkeitsrecht .allgemein .gebietskoerperschaft .ja .nein .ja true = .nein ∧ oeffentlichkeitsrecht .allgemein .gebietskoerperschaft .ja .ja .nein true = .nein ∧
    oeffentlichkeitsrecht .allgemein .mensch .ja .ja .ja true = .nein ∧ betreiberPasst .gemischteGesellschaft = .offen ∧
    [Art.allgemein, .sonderkrankenanstalt, .pflegeanstalt, .sanatorium, .ambulatorium, .militaerisch].map kannOeffentlichSein = [true, true, true, false, false, false] := by decide

/-- Veränderung in einem öffentlichen Spital. -/
inductive Veraenderung where
  /-- Neue Abteilung, andere neue Einheit mit Betten oder neues Ambulatorium. -/
  | neueEinheit
  | verlegung
  | sonstige (erheblich : Wertung)
  deriving DecidableEq, Repr

/-- § 17 Abs 2: Muss die Landesregierung das Öffentlichkeitsrecht neu überprüfen? Ergebnis und Verleihung sind zu verlautbaren. `nein` heißt nur, dass § 17 es nicht verlangt.
    * @key 10010285/p17/abs1
    * @key 10010285/p17/abs2 -/
def neuUeberpruefen : Veraenderung → Wertung
  | .neueEinheit | .verlegung => .ja
  | .sonstige erheblich => erheblich

/-- **Erweiterung oder Verlegung:** Dann prüft das Land das Öffentlichkeitsrecht neu, bei anderen Änderungen nur, wenn sie erheblich sind. -/
theorem oeffentlichkeitsrecht_neu_pruefen :
    neuUeberpruefen .neueEinheit = .ja ∧ neuUeberpruefen .verlegung = .ja ∧ neuUeberpruefen (.sonstige .nein) = .nein ∧ neuUeberpruefen (.sonstige .ja) = .ja := by decide

/-! ## Pflicht des Landes und Plan (§§ 10a, 18) -/

/-- Wie ein Land für Spitalspflege sorgt. -/
inductive Weg where
  /-- Eigene öffentliche Spitäler im Land. -/
  | eigeneSpitaeler
  /-- Vereinbarung mit den Trägern anderer Spitäler. -/
  | vereinbarung
  /-- Einweisung in ein Spital im Nachbarland. `grenzgebiet`: Die Person wohnt im Grenzgebiet der Länder. -/
  | nachbarland (grenzgebiet : Bool)
  deriving DecidableEq, Repr

/-- § 18 Abs 1: Erfüllt das Land seine Pflicht für diese Person auf diesem Weg? `offen` heißt: § 18 sagt es nicht.
    * @key 10010285/p18/abs1/satz1
    * @key 10010285/p18/abs1/satz3 -/
def landErfuelltPflicht : Weg → Wertung
  | .eigeneSpitaeler | .vereinbarung => .ja
  | .nachbarland grenzgebiet => if grenzgebiet then .ja else .offen

/-- **Spital im Nachbarland:** Für Menschen aus dem Grenzgebiet genügt auch ein Spital im Nachbarland. Für andere sagt § 18 es nicht. -/
theorem spital_im_nachbarland :
    landErfuelltPflicht .eigeneSpitaeler = .ja ∧ landErfuelltPflicht .vereinbarung = .ja ∧ landErfuelltPflicht (.nachbarland true) = .ja ∧ landErfuelltPflicht (.nachbarland false) = .offen := by decide

/-- § 10a Abs 1 Satz 1: Muss die Landesregierung einen eigenen Landeskrankenanstaltenplan verordnen? `einvernehmen`: Land und Sozialversicherung haben sich über die verbindlichen Teile des regionalen Strukturplans geeinigt.
    * @key 10010285/p10a/abs1/satz1 -/
def landesplanNoetig (einvernehmen : Bool) : Wertung := if einvernehmen then .offen else .ja

/-- **Plan ohne Einigung:** Einigen sich Land und Sozialversicherung nicht, muss das Land selbst einen Plan verordnen. -/
theorem landesplan_ohne_einigung : landesplanNoetig false = .ja ∧ landesplanNoetig true = .offen := by decide

/-! ## Angliederung an ein anderes Spital (§ 19) -/

/-- § 19 Abs 1 Satz 2 und Abs 2: Ist ein Angliederungsvertrag nach diesen Absätzen genehmigt? `andereRegierung`: Zustimmung der zweiten Landesregierung, sie zählt nur bei Spitälern in verschiedenen Ländern.
    * @key 10010285/p19/abs1/satz2
    * @key 10010285/p19/abs2 -/
def angliederungGenehmigt (verschiedeneLaender eigeneRegierung andereRegierung : Bool) : Bool := eigeneRegierung && (!verschiedeneLaender || andereRegierung)

/-- § 19 Abs 1 Satz 3: Muss die Landesregierung die Genehmigung versagen oder widerrufen?
    * @key 10010285/p19/abs1/satz3 -/
def angliederungVersagen (widersprichtDemPlan : Wertung) : Wertung := if widersprichtDemPlan = .ja then .ja else .offen

/-- § 19 Abs 3: Gilt, wer im angegliederten Spital liegt, als Patient der Hauptanstalt? `dortUntergebracht`: Die Hauptanstalt hat ihn dort untergebracht. Für andere Patienten sagt Abs 3 nichts.
    * @key 10010285/p19/abs3 -/
def patientDerHauptanstalt (dortUntergebracht : Bool) : Wertung := if dortUntergebracht then .ja else .offen

/-- **Angegliedertes Spital:** Der Vertrag braucht bei zwei Ländern beide Genehmigungen. Wer von der Hauptanstalt dorthin gebracht wird, bleibt ihr Patient. -/
theorem angliederung_zweier_spitaeler :
    angliederungGenehmigt true true false = false ∧ angliederungGenehmigt true true true = true ∧ angliederungGenehmigt false true false = true ∧ angliederungGenehmigt false false true = false ∧
    angliederungVersagen .ja = .ja ∧ angliederungVersagen .nein = .offen ∧ patientDerHauptanstalt true = .ja ∧ patientDerHauptanstalt false = .offen := by decide

/-! ## Ausschreibung (§ 21) -/

/-- Stelle in einem öffentlichen Spital. -/
inductive Stelle where
  /-- Ärztliche Leitung des Spitals, einer Abteilung, eines Departments, eines Fachschwerpunkts, der Prosektur oder eines Ambulatoriums. -/
  | aerztlicheLeitung
  /-- Konsiliararzt oder Konsiliarzahnarzt. -/
  | konsiliararzt
  /-- Leitung der Anstaltsapotheke. -/
  | apothekenleitung
  | andere
  deriving DecidableEq, Repr

/-- § 21 Abs 1 Satz 1 und Abs 2: Muss ein öffentliches Spital die Stelle ausschreiben? `nachHochschulrecht`: Sie wird nach Hochschulvorschriften besetzt. Für andere Stellen sagt § 21 nichts.
    * @key 10010285/p21/abs1/satz1
    * @key 10010285/p21/abs2 -/
def ausschreiben (nachHochschulrecht : Bool) : Stelle → Wertung
  | .aerztlicheLeitung | .konsiliararzt | .apothekenleitung => ofBool (!nachHochschulrecht)
  | .andere => .offen

/-- **Primararzt gesucht:** Leitende Stellen für Ärzte und Apotheker sind in öffentlichen Spitälern auszuschreiben, außer sie werden nach Hochschulrecht besetzt. -/
theorem leitende_stellen_ausschreiben :
    [Stelle.aerztlicheLeitung, .konsiliararzt, .apothekenleitung].all (fun s => ausschreiben false s == .ja && ausschreiben true s == .nein) = true ∧ ausschreiben false .andere = .offen := by decide

end AustrianLawLean.KAKuG.OeffentlicheSpitaeler
