import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Quellenangabe, Änderungsverbot, Zitat-Beispiele und Verlegeranteil (§§ 42f, 57, 57a UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 29. Dezember 2026, CC BY 4.0. § 42f (`NOR40241393`), § 57 (`NOR40241409`),
§ 57a (`NOR40241425`).

Ob ein Zitat oder eine andere freie Werknutzung zulässig ist, ist eine Frage. Ob die Quelle anzugeben ist, eine zweite.

* **Stets (§ 57 Abs 2):** bei §§ 42f, 45, 47, 48, 51 und § 54 Abs 1 Z 1 bis 3 mit Titel und Urheberbezeichnung.
* **Außer wenn unmöglich (Abs 3a):** etwa bei Tagesberichten (außer beiläufig), Reden, § 42g und verwaisten Werken, samt Name des Urhebers.
* **Sonst (Abs 4):** nach den Gewohnheiten im redlichen Verkehr, also `offen`.
* **Ändern (Abs 1):** nach § 21 zu beurteilen; Sinn und Wesen dürfen nie entstellt werden.
* **Geltung:** Gerechnet ist die Fassung vom 29. Dezember 2026. § 42f und § 57 gelten in dieser Fassung seit 1. Jänner 2022; ältere Fälle sind nicht geprüft. § 57a gilt seit 1. Jänner 2022 (§ 116 Abs 13 Satz 2), davor ist die Beteiligung `offen`.

## Zweifel

* **Zitat und Parodie (§ 57 Abs 2):** Der Satz nennt § 42f ohne Einschränkung, also auch Karikatur, Parodie und Pastiche (Abs 2). Das Modell nimmt den Wortlaut.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 42f Abs 1 Z 1 bis 5, 57, 57a UrhG: Quellenangabe, Änderungsverbot, Zitat-Regelbeispiele, Verlegeranteil | `urhg_quelle_beispiele`, `regelbeispiele_42f`

namespace AustrianLawLean.UrhG.Quellenangabe

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UrhG (allesErfuellt)
open AustrianLawLean.Grundlagen (Datum)

/-- Regelbeispiele des § 42f Abs 1 Z 1 bis 5. -/
inductive Regelbeispiel where
  /-- Einzelne erschienene Werke in ein wissenschaftliches Werk als Hauptsache (Z 1). -/
  | wissenschaftlichesWerk
  /-- Werke der bildenden Künste bei einem wissenschaftlichen oder belehrenden Vortrag (Z 2). -/
  | vortragMitKunstwerk
  /-- Stellen eines veröffentlichten Sprachwerkes in einem selbstständigen neuen Werk (Z 3). -/
  | stelleInNeuemWerk
  /-- Stellen eines veröffentlichten Musikwerkes in einer literarischen Arbeit (Z 4). -/
  | musikstelleInLiteratur
  /-- Stellen eines erschienenen Werkes in einem selbstständigen neuen Werk (Z 5). -/
  | erschieneneStelleInNeuemWerk
  deriving DecidableEq, Repr

/-- § 42f Abs 1 Satz 2: Liegt ein Regelbeispiel vor? `ja`, wenn alle seine Merkmale erfüllt sind; sonst `offen`, denn das Zitat kann auch sonst zulässig sein („insbesondere“).
    `gegenstandVeroeffentlichtOderErschienen` meint je nach Ziffer veröffentlicht oder erschienen. `kunstNurZurErlaeuterung`: Bei Z 1 sind Bildwerke und Darstellungen (§ 2 Z 3) nur zur Erläuterung zulässig, bei Z 2 nur bloß zur Erläuterung.
    `nurEinzelneWerkeOderStellen`: „einzelne Werke“ (Z 1) oder „einzelne Stellen“ (Z 3 bis 5); Z 2 verlangt das nicht.
    `bildOderDarstellung`: Das aufgenommene Werk ist eines der bildenden Künste oder des § 2 Z 3.
    * @key 10001848/p42f/abs1/satz2
    * @key 10001848/p42f/abs1/z1
    * @key 10001848/p42f/abs1/z2
    * @key 10001848/p42f/abs1/z3
    * @key 10001848/p42f/abs1/z4
    * @key 10001848/p42f/abs1/z5 -/
def regelbeispiel (z : Regelbeispiel) (gegenstandVeroeffentlichtOderErschienen hauptsacheOderSelbststaendigesWerk nurZurErlaeuterung nurEinzelneWerkeOderStellen : Wertung) (bildOderDarstellung : Bool) : Wertung :=
  let erfuellt := allesErfuellt [gegenstandVeroeffentlichtOderErschienen, hauptsacheOderSelbststaendigesWerk,
    if z == .vortragMitKunstwerk then ja else nurEinzelneWerkeOderStellen,
    match z with
    | .wissenschaftlichesWerk => if bildOderDarstellung then nurZurErlaeuterung else ja
    | .vortragMitKunstwerk => nurZurErlaeuterung
    | _ => ja]
  match erfuellt with
  | .ja => ja
  | _ => offen

/-- **Regelbeispiele:** Ein Foto in einer wissenschaftlichen Arbeit nur zur Erläuterung ist ein Beispielsfall, als Schmuck nicht. Fehlt ein Merkmal, bleibt es offen. -/
theorem regelbeispiele_42f :
    regelbeispiel .wissenschaftlichesWerk ja ja ja ja true = ja ∧ regelbeispiel .wissenschaftlichesWerk ja ja nein ja true = offen ∧ regelbeispiel .wissenschaftlichesWerk ja ja nein ja false = ja ∧
    regelbeispiel .wissenschaftlichesWerk ja ja ja nein true = offen ∧ regelbeispiel .vortragMitKunstwerk ja ja ja nein true = ja ∧ regelbeispiel .vortragMitKunstwerk ja ja nein ja false = offen ∧ regelbeispiel .stelleInNeuemWerk ja ja nein ja false = ja ∧
    regelbeispiel .stelleInNeuemWerk ja ja ja nein false = offen ∧ regelbeispiel .musikstelleInLiteratur nein ja ja ja false = offen ∧ regelbeispiel .erschieneneStelleInNeuemWerk ja nein ja ja false = offen ∧ regelbeispiel .erschieneneStelleInNeuemWerk ja ja ja nein false = offen := by decide

/-- Die freie Werknutzung, auf die sich die Nutzung stützt. -/
inductive Grundlage where
  | zitat42f | schulbuch45 | vertonung47 | liedtext48 | noten51 | kataloge54Z1bis3
  | presseartikel44
  | tagesbericht42c | kunstvortrag42fZ2 | rede43 | medienanstalt56a | stelleAufTonOderBildTraeger42f
  | digitalerUnterricht42g | verwaistOderNichtVerfuegbar56eOder56f
  /-- Eine andere freie Werknutzung (etwa Privatkopie oder Straßenbild). -/
  | andere
  deriving DecidableEq, Repr

/-- § 57 Abs 2 bis 4: Muss die Quelle angegeben werden? `ja`: Abs 2 (stets), Abs 3 (Presseartikel) oder Abs 3a (außer wenn unmöglich; bei § 42c außer bei bloß beiläufiger Einbeziehung). `offen`: nach den Gewohnheiten (Abs 4).
    `unmoeglich` und `beilaeufig` sind nur für Abs 3a von Bedeutung.
    Der Kunstvortrag (§ 42f Abs 1 Z 2) und die Stelle auf Ton- oder Bildträgern (§ 42f) fallen auch unter Abs 2: Die Quelle ist stets anzugeben. Abs 3a kommt „darüber hinaus“ mit dem Namen des Urhebers dazu; seine Unmöglichkeit nimmt die Pflicht nach Abs 2 nicht weg.
    * @key 10001848/p57/abs2/satz1
    * @key 10001848/p57/abs3a/satz1
    * @key 10001848/p57/abs3a/z1
    * @key 10001848/p57/abs3a/z2
    * @key 10001848/p57/abs3a/z3
    * @key 10001848/p57/abs3a/z3a
    * @key 10001848/p57/abs3a/z4
    * @key 10001848/p57/abs4 -/
def quelleAnzugeben (g : Grundlage) (unmoeglich beilaeufig : Wertung) : Wertung :=
  match g with
  | .zitat42f | .schulbuch45 | .vertonung47 | .liedtext48 | .noten51 | .kataloge54Z1bis3 | .presseartikel44 | .kunstvortrag42fZ2 | .stelleAufTonOderBildTraeger42f => ja
  | .tagesbericht42c => und unmoeglich.nicht beilaeufig.nicht
  | .rede43 | .medienanstalt56a | .digitalerUnterricht42g | .verwaistOderNichtVerfuegbar56eOder56f => unmoeglich.nicht
  | .andere => offen

/-- **Quelle:** Beim Zitat immer. In der Tagesberichterstattung nicht, wenn das Werk nur beiläufig vorkommt. Bei anderen Nutzungen nach Gewohnheit. -/
theorem urhg_quelle_beispiele :
    quelleAnzugeben .zitat42f ja ja = ja ∧ quelleAnzugeben .noten51 nein nein = ja ∧ quelleAnzugeben .tagesbericht42c nein nein = ja ∧ quelleAnzugeben .tagesbericht42c nein ja = nein ∧ quelleAnzugeben .tagesbericht42c ja nein = nein ∧
    quelleAnzugeben .digitalerUnterricht42g nein ja = ja ∧ quelleAnzugeben .digitalerUnterricht42g ja nein = nein ∧ quelleAnzugeben .rede43 offen nein = offen ∧ quelleAnzugeben .kunstvortrag42fZ2 ja nein = ja ∧ quelleAnzugeben .stelleAufTonOderBildTraeger42f ja nein = ja ∧ quelleAnzugeben .andere nein nein = offen := by decide

/-- Was in der Quellenangabe stehen muss. -/
inductive Angabe where
  | titel | urheberbezeichnung | genaueStelle | sammlung
  /-- Die benutzte Zeitung oder Zeitschrift. -/
  | benutzteZeitung
  /-- Die dort als Quelle angeführte andere Zeitung oder Zeitschrift. -/
  | dortGenannteZeitung
  deriving DecidableEq, Repr

/-- § 57 Abs 2 Satz 2 bis 5: Inhalt der Quellenangabe nach Abs 2. `schulbuchTeilMitUrheberNamen`: Teil eines Sprachwerks im Schulbuch (§ 45), bezeichnet mit dem Namen oder Decknamen: dann braucht es den Titel nicht. `zitatStellenNachZ1oderZ3`: Stellen so genau, dass sie auffindbar sind, und die Sammlung, wenn daraus entnommen.
    * @key 10001848/p57/abs2/satz2
    * @key 10001848/p57/abs2/satz3
    * @key 10001848/p57/abs2/satz4
    * @key 10001848/p57/abs2/satz5 -/
def pflichtangaben (schulbuchTeilMitUrheberNamen zitatStellenNachZ1oderZ3 ausSammlung : Bool) : List Angabe :=
  [.urheberbezeichnung] ++ (if schulbuchTeilMitUrheberNamen then [] else [.titel]) ++
    (if zitatStellenNachZ1oderZ3 then .genaueStelle :: (if ausSammlung then [.sammlung] else []) else [])

/-- **Angaben:** Beim Zitat aus einem Buch in einer Sammlung: Name, Titel, Stelle und Sammlung. Im Schulbuch bei Namensnennung ohne Titel. -/
theorem urhg_pflichtangaben_beispiele :
    pflichtangaben false true true = [.urheberbezeichnung, .titel, .genaueStelle, .sammlung] ∧ pflichtangaben false false true = [.urheberbezeichnung, .titel] ∧ pflichtangaben true false false = [.urheberbezeichnung] := by decide

/-- § 57 Abs 3 Satz 1: Zusätzlich beim übernommenen Aufsatz: welche Zeitung oder Zeitschrift ist zu nennen? Die benutzte; nennt diese eine andere als Quelle, dann die andere. Der Name des Urhebers kommt dazu.
    * @key 10001848/p57/abs3/satz1 -/
def pressequelle (dortAndereQuelleGenannt : Bool) : Angabe := if dortAndereQuelleGenannt then .dortGenannteZeitung else .benutzteZeitung

/-- Wem die Ansprüche nach § 57 Abs 3 Satz 2 zustehen. -/
inductive Anspruchsinhaber where
  | herausgeber | verleger
  /-- Satz 2 gibt niemandem einen Anspruch. -/
  | nichtNachSatz2
  deriving DecidableEq, Repr

/-- § 57 Abs 3 Satz 2: Wird die Angabe der Zeitung oder Zeitschrift unterlassen, hat ihr Herausgeber Ansprüche wie ein Urheber bei fehlender Urheberbezeichnung, wenn er nicht genannt ist ihr Verleger.
    * @key 10001848/p57/abs3/satz2 -/
def anspruchBeiFehlenderZeitungsangabe (zeitungsangabeUnterlassen herausgeberGenannt : Bool) : Anspruchsinhaber :=
  if !zeitungsangabeUnterlassen then .nichtNachSatz2 else if herausgeberGenannt then .herausgeber else .verleger

/-- § 57 Abs 1: Sind Änderungen am Werk, Titel oder an der Urheberbezeichnung zulässig? `entstellt` (Sinn und Wesen): nie. Sonst richtet es sich nach § 21 (`offen`).
    * @key 10001848/p57/abs1/satz1
    * @key 10001848/p57/abs1/satz2 -/
def aenderungZulaessig (entstelltSinnUndWesen : Wertung) : Wertung := match entstelltSinnUndWesen with
  | .ja => nein
  | _ => offen

/-- § 57a: Ist der Verleger an den gesetzlichen Vergütungsansprüchen zu beteiligen? Wenn der Urheber dem Verleger ein Recht eingeräumt hat, außer die Parteien haben dabei die Beteiligung ausgeschlossen. Der Anspruch nur über eine gemeinsame Verwertungsgesellschaft von Urhebern und Verlegern.
    `nutzungAm`: Tag der Nutzung. § 57a gilt ab 1. Jänner 2022, auch für ältere Verträge (§ 116 Abs 13 Satz 2, Abs 16 Satz 2); davor `offen`.
    * @key 10001848/p57a/t1/satz1
    * @key 10001848/p57a/t1/satz2
    * @key 10001848/p116/abs13/satz2 -/
def verlegerBeteiligung (nutzungAm : Datum) (rechtEingeraeumt beteiligungBeiEinraeumungAusgeschlossen : Wertung) (gemeinsameVerwertungsgesellschaft : Bool) : Wertung :=
  if nutzungAm.lt ⟨2022, 1, 1⟩ then offen else
  if gemeinsameVerwertungsgesellschaft then und rechtEingeraeumt beteiligungBeiEinraeumungAusgeschlossen.nicht else nein

/-- **Entstellung, Zeitungsquelle, Verleger:** Wird Sinn und Wesen entstellt, nein. Hat der Verlag ein Recht und ist nichts ausgeschlossen, ist er beteiligt. -/
theorem aenderung_und_verleger :
    aenderungZulaessig ja = nein ∧ aenderungZulaessig nein = offen ∧ aenderungZulaessig offen = offen ∧
    anspruchBeiFehlenderZeitungsangabe true true = .herausgeber ∧ anspruchBeiFehlenderZeitungsangabe true false = .verleger ∧ anspruchBeiFehlenderZeitungsangabe false true = .nichtNachSatz2 ∧ pressequelle true = .dortGenannteZeitung ∧ pressequelle false = .benutzteZeitung ∧
    verlegerBeteiligung ⟨2022, 1, 1⟩ ja nein true = ja ∧ verlegerBeteiligung ⟨2021, 12, 31⟩ ja nein true = offen ∧ verlegerBeteiligung ⟨2026, 5, 4⟩ ja ja true = nein ∧ verlegerBeteiligung ⟨2026, 5, 4⟩ nein nein true = nein ∧ verlegerBeteiligung ⟨2026, 5, 4⟩ ja nein false = nein := by decide

end AustrianLawLean.UrhG.Quellenangabe
