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
* **Seit wann:** §§ 42g, 56e und 56f in dieser Liste seit der Fassung vom 1. Jänner 2022.

## Zweifel

* **Zitat und Parodie (§ 57 Abs 2):** Der Satz nennt § 42f ohne Einschränkung, also auch Karikatur, Parodie und Pastiche (Abs 2). Das Modell nimmt den Wortlaut.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 42f Abs 1 Z 1 bis 5, 57, 57a UrhG: Quellenangabe, Änderungsverbot, Zitat-Regelbeispiele, Verlegeranteil | `quelle_beispiele`, `regelbeispiele_42f`

namespace AustrianLawLean.UrhG.Quellenangabe

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UrhG (allesErfuellt)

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
    `bildOderDarstellung`: Das aufgenommene Werk ist eines der bildenden Künste oder des § 2 Z 3.
    * @key 10001848/p42f/abs1/satz2
    * @key 10001848/p42f/abs1/z1
    * @key 10001848/p42f/abs1/z2
    * @key 10001848/p42f/abs1/z3
    * @key 10001848/p42f/abs1/z4
    * @key 10001848/p42f/abs1/z5 -/
def regelbeispiel (z : Regelbeispiel) (gegenstandVeroeffentlichtOderErschienen hauptsacheOderSelbststaendigesWerk nurZurErlaeuterung : Wertung) (bildOderDarstellung : Bool) : Wertung :=
  let erfuellt := allesErfuellt [gegenstandVeroeffentlichtOderErschienen, hauptsacheOderSelbststaendigesWerk,
    match z with
    | .wissenschaftlichesWerk => if bildOderDarstellung then nurZurErlaeuterung else ja
    | .vortragMitKunstwerk => nurZurErlaeuterung
    | _ => ja]
  match erfuellt with
  | .ja => ja
  | _ => offen

/-- **Regelbeispiele:** Ein Foto in einer wissenschaftlichen Arbeit nur zur Erläuterung ist ein Beispielsfall, als Schmuck nicht. Fehlt ein Merkmal, bleibt es offen. -/
theorem regelbeispiele_42f :
    regelbeispiel .wissenschaftlichesWerk ja ja ja true = ja ∧ regelbeispiel .wissenschaftlichesWerk ja ja nein true = offen ∧ regelbeispiel .wissenschaftlichesWerk ja ja nein false = ja ∧
    regelbeispiel .vortragMitKunstwerk ja ja ja true = ja ∧ regelbeispiel .vortragMitKunstwerk ja ja nein false = offen ∧ regelbeispiel .stelleInNeuemWerk ja ja nein false = ja ∧
    regelbeispiel .musikstelleInLiteratur nein ja ja false = offen ∧ regelbeispiel .erschieneneStelleInNeuemWerk ja nein ja false = offen := by decide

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
  | .zitat42f | .schulbuch45 | .vertonung47 | .liedtext48 | .noten51 | .kataloge54Z1bis3 | .presseartikel44 => ja
  | .tagesbericht42c => und unmoeglich.nicht beilaeufig.nicht
  | .kunstvortrag42fZ2 | .rede43 | .medienanstalt56a | .stelleAufTonOderBildTraeger42f | .digitalerUnterricht42g | .verwaistOderNichtVerfuegbar56eOder56f => unmoeglich.nicht
  | .andere => offen

/-- **Quelle:** Beim Zitat immer. In der Tagesberichterstattung nicht, wenn das Werk nur beiläufig vorkommt. Bei anderen Nutzungen nach Gewohnheit. -/
theorem quelle_beispiele :
    quelleAnzugeben .zitat42f ja ja = ja ∧ quelleAnzugeben .noten51 nein nein = ja ∧ quelleAnzugeben .tagesbericht42c nein nein = ja ∧ quelleAnzugeben .tagesbericht42c nein ja = nein ∧ quelleAnzugeben .tagesbericht42c ja nein = nein ∧
    quelleAnzugeben .digitalerUnterricht42g nein ja = ja ∧ quelleAnzugeben .digitalerUnterricht42g ja nein = nein ∧ quelleAnzugeben .rede43 offen nein = offen ∧ quelleAnzugeben .andere nein nein = offen := by decide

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
theorem pflichtangaben_beispiele :
    pflichtangaben false true true = [.urheberbezeichnung, .titel, .genaueStelle, .sammlung] ∧ pflichtangaben false false true = [.urheberbezeichnung, .titel] ∧ pflichtangaben true false false = [.urheberbezeichnung] := by decide

/-- § 57 Abs 3 Satz 1: Zusätzlich beim übernommenen Aufsatz: welche Zeitung oder Zeitschrift ist zu nennen? Die benutzte; nennt diese eine andere als Quelle, dann die andere. Der Name des Urhebers kommt dazu.
    * @key 10001848/p57/abs3/satz1 -/
def pressequelle (dortAndereQuelleGenannt : Bool) : Angabe := if dortAndereQuelleGenannt then .dortGenannteZeitung else .benutzteZeitung

/-- § 57 Abs 3 Satz 2: Bekommt der Herausgeber (ohne ihn der Verleger) Ansprüche wie ein Urheber bei fehlender Urheberbezeichnung? Wenn die Zeitung oder Zeitschrift nicht angegeben wird.
    * @key 10001848/p57/abs3/satz2 -/
def zeitungsherausgeberAnspruch (zeitungsangabeUnterlassen : Wertung) : Wertung := match zeitungsangabeUnterlassen with
  | .ja => ja
  | _ => offen

/-- § 57 Abs 1: Sind Änderungen am Werk, Titel oder an der Urheberbezeichnung zulässig? `entstellt` (Sinn und Wesen): nie. Sonst richtet es sich nach § 21 (`offen`).
    * @key 10001848/p57/abs1/satz1
    * @key 10001848/p57/abs1/satz2 -/
def aenderungZulaessig (entstelltSinnUndWesen : Wertung) : Wertung := match entstelltSinnUndWesen with
  | .ja => nein
  | _ => offen

/-- § 57a: Ist der Verleger an den gesetzlichen Vergütungsansprüchen zu beteiligen? Wenn der Urheber dem Verleger ein Recht eingeräumt hat, außer die Parteien haben dabei die Beteiligung ausgeschlossen. Der Anspruch nur über eine gemeinsame Verwertungsgesellschaft von Urhebern und Verlegern.
    * @key 10001848/p57a/t1/satz1
    * @key 10001848/p57a/t1/satz2 -/
def verlegerBeteiligung (rechtEingeraeumt beteiligungBeiEinraeumungAusgeschlossen : Wertung) (gemeinsameVerwertungsgesellschaft : Bool) : Wertung :=
  if gemeinsameVerwertungsgesellschaft then und rechtEingeraeumt beteiligungBeiEinraeumungAusgeschlossen.nicht else nein

/-- **Entstellung, Zeitungsquelle, Verleger:** Wird Sinn und Wesen entstellt, nein. Hat der Verlag ein Recht und ist nichts ausgeschlossen, ist er beteiligt. -/
theorem aenderung_und_verleger :
    aenderungZulaessig ja = nein ∧ aenderungZulaessig nein = offen ∧ aenderungZulaessig offen = offen ∧
    zeitungsherausgeberAnspruch ja = ja ∧ zeitungsherausgeberAnspruch nein = offen ∧ pressequelle true = .dortGenannteZeitung ∧ pressequelle false = .benutzteZeitung ∧
    verlegerBeteiligung ja nein true = ja ∧ verlegerBeteiligung ja ja true = nein ∧ verlegerBeteiligung nein nein true = nein ∧ verlegerBeteiligung ja nein false = nein := by decide

end AustrianLawLean.UrhG.Quellenangabe
