import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Leichen- und Bestattungsgesetz: Privatobduktion (§ 13)

Quelle: RIS, Wiener Leichen- und Bestattungsgesetz (Wr. LBG), Gesetzesnummer 20000276, Fassung vom 13. Dezember 2026,
CC BY 4.0. Zitiert werden § 13 (`LWI40005123`, gilt seit 1. 1. 2014), § 12 (`LWI40005122`) und § 36 (`LWI40016408`, seit 14. 12. 2023).

**§ 13** (Überschrift „Privatobduktion“): „(1) Eine nicht von der Behörde angeordnete Obduktion (Privatobduktion) ist nur
zulässig, wenn die verstorbene Person bei Lebzeiten einer Obduktion zugestimmt hat oder die Ehegattin oder der Ehegatte
oder die eingetragene Partnerin oder der eingetragene Partner, die Kinder und die Eltern der verstorbenen Person
einvernehmlich der Obduktion zustimmen. (2) Eine Privatobduktion darf erst nach Ausstellung der Todesbescheinigung
durchgeführt werden. An Leichen, die auf behördliche Anordnung nach bundesrechtlichen Vorschriften oder nach § 12
bereits obduziert wurden, ist die Vornahme einer Privatobduktion nicht zulässig. (3) Der Obduzent muss ein in
Österreich gemäß den ärzterechtlichen Bestimmungen zur Ausübung des ärztlichen Berufes berechtigter Arzt sein. Die
Privatobduktion darf nur in Räumen vorgenommen werden, die in sanitärer Hinsicht hiefür geeignet sind. Der Obduzent
hat die beabsichtigte Privatobduktion dem Magistrat unter Angabe des Namens des Toten und unter Angabe von Zeit und Ort
der Obduktion unverzüglich anzuzeigen. […] (4) Die Entnahme von Leichenteilen bei einer Privatobduktion ist nur
insoweit zulässig, als es sich lediglich um Material zu diagnostischen Untersuchungen handelt. (5) § 12 Abs. 3 bis 5
und 8 gilt sinngemäß.“

**§ 12** (Auszug, gilt nach § 13 Abs 5 sinngemäß): „(3) Kommt im Verlauf der Obduktion ein Umstand hervor, der die
gerichtliche Obduktion geboten erscheinen lässt, hat die Obduzentin oder der Obduzent die Obduktion zu unterbrechen und
ihre oder seine Wahrnehmungen der Landespolizeidirektion Wien unverzüglich mitzuteilen. (4) Kommt im Verlauf der Obduktion
ein Umstand hervor, der die Obduktion nach anderen bundesrechtlichen Vorschriften geboten erscheinen lässt, hat der
Obduzent die Obduktion zu unterbrechen und seine Wahrnehmungen dem Magistrat unverzüglich mitzuteilen. […] (5) Nach
erfolgter Obduktion sind die Hautschnitte sorgfältig zu vernähen und ist die Leiche zu reinigen. […] (8) Über jede
behördlich angeordnete Obduktion ist ein Protokoll aufzunehmen, das zu enthalten hat: 1. Identität des Obduzierten, 2.
erhobener Befund, 3. Krankheitsdiagnose, 4. Todesursache. Das Protokoll ist vom Obduzenten zu unterfertigen und dem
Magistrat zu übergeben.“

**§ 36 Abs 1 Z 4, Abs 2** (Auszug): Eine Verwaltungsübertretung begeht, „sofern keine gerichtlich strafbare Handlung
vorliegt, wer: […] 4. entgegen den Bestimmungen des § 13 eine Privatobduktion vornimmt“; Geldstrafe „bis zu 20 000
Euro, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu vier Wochen“.

## Lesarten

* **„Einvernehmlich“ in Abs 1 Satz 1:** Das Gesetz nennt Ehegatten oder eingetragenen Partner, Kinder und Eltern mit „und“
  und verlangt Einvernehmen. Das Modell liest es so: Jede *vorhandene* der drei Gruppen muss zugestimmt haben; wer nicht
  vorhanden ist (kein Ehegatte, keine Eltern mehr), muss nicht zustimmen (*Lesart*; Rechtsprechung dazu nicht gefunden).
  Verweigert eine vorhandene Gruppe, ist die Zustimmung der Angehörigen nicht gegeben, auch wenn die anderen zustimmen.
* **Keine einzige Gruppe vorhanden:** Der Wortlaut sagt nicht, ob dann „einvernehmlich“ ohne weiteres erfüllt ist. Das
  Modell lässt es offen (`Wertung.offen`).
* **Zustimmung bei Lebzeiten:** Sie genügt allein (Abs 1: „oder“). Ein Widerspruch der Angehörigen ändert daran im
  Wortlaut nichts; das Modell folgt dem Wortlaut.
* **Sanitär geeignete Räume** (Abs 3 Satz 2) ist eine Wertung und Parameter (`Wertung`), nie voreingestellt.

## Rechtsprechung

Abgefragt (ris.py, mit RIS-Gate): `judikatur "LeichenbestattungsG Wr. 2004"` bei Vwgh (18 Rechtssätze, keiner zu § 13), Vfgh
(0), Lvwg (3, keine zu § 13); Suchworte ‚Leichen- und Bestattungsgesetz‘ bei Justiz (0). Keine Rechtsprechung zu § 13.

## Befunde

* Die Privatobduktion hat vier voneinander unabhängige Hindernisse: fehlende Zustimmung (Abs 1), fehlende
  Todesbescheinigung oder bereits behördliche Obduktion (Abs 2), kein berechtigter Arzt (Abs 3), und Räume, die nicht
  geeignet sind (Abs 3). Für die fehlende Todesbescheinigung ist bewiesen, dass sie das Ergebnis „nein“ macht, auch wenn andere Voraussetzungen
  noch offen sind (`privatobduktion_hindernis_schlaegt_offen`); für die übrigen Hindernisse zeigen Beispiele auf dem
  `muster` den Ausgang „nein“ (`kind_verweigert`, `nach_behoerdlicher_obduktion_unzulaessig`, `kein_arzt_unzulaessig`,
  `raeume_nein_und_offen`).
* Eine einzige verweigernde Angehörigengruppe sperrt die Zustimmung der Angehörigen (`angehoerige_eine_verweigert`, ausgewiesen).
* Die Zustimmung zu Lebzeiten ersetzt die der Angehörigen (`lebzeiten_genuegt`).

## Nicht modelliert

* § 13 Abs 3 Satz 3 und 4 (Anzeige an den Magistrat, Überwachung durch ein amtsärztliches Organ); aus § 12 Abs 5 die
  Ausführung (vernähen, reinigen) und aus § 12 Abs 8 die Übergabe des Protokolls an den Magistrat, Pflichten ohne
  Rechenregel. `zulaessig` sagt mit `ja`, dass die Voraussetzungen des
  § 13 Abs 1 bis 3 für die Vornahme erfüllt sind; § 12 Abs 3 bis 5 und 8 fügen keine Voraussetzung für den Beginn hinzu,
  sondern Pflichten während und nach der Obduktion.
* § 13 Abs 4 (Entnahme von Leichenteilen nur, soweit es sich lediglich um Material zu diagnostischen Untersuchungen handelt):
  Wortlaut ohne Rechenregel, keine eigene Funktion.
* §§ 11 und 12 (behördlich angeordnete Obduktion): nur als Sperre der Privatobduktion (`bereitsBehoerdlichObduziert`).
* Die Höhe der Strafe (§ 36 Abs 2: bis 20 000 Euro; als `WrLBG.Totenbeschau.strafeHoechstCent`).
* Wer im Einzelfall „Kind“ oder „Elternteil“ ist (Adoptiv- und Stiefverhältnisse) und die Form der Zustimmung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13 Wiener Leichen- und Bestattungsgesetz (Privatobduktion: Zustimmung, Todesbescheinigung, Arzt, Räume) | `privatobduktion_hindernis_schlaegt_offen`, `keine_angehoerigen_offen`

namespace AustrianLawLean.WrLBG.Obduktion

open AustrianLawLean.Grundlagen.Wertung Wertung

/-- Die Lage einer Angehörigengruppe nach § 13 Abs 1 (Pflichtfeld, keine Voreinstellung). -/
inductive Lage where
  /-- Die Gruppe gibt es nicht (kein Ehegatte oder eingetragener Partner, keine Kinder, keine Eltern mehr). -/
  | nichtVorhanden
  /-- Die Gruppe hat der Obduktion zugestimmt, das heißt alle ihre Angehörigen (etwa alle Kinder). -/
  | zugestimmt
  /-- Die Gruppe ist vorhanden und hat nicht zugestimmt; dafür genügt ein Angehöriger der Gruppe, der nicht zustimmt. -/
  | nichtZugestimmt
  deriving DecidableEq, Repr

/-- Die drei Angehörigengruppen des § 13 Abs 1: Ehegatte oder eingetragener Partner, Kinder, Eltern. -/
structure Angehoerige where
  ehegatteOderPartner : Lage
  kinder : Lage
  eltern : Lage
  deriving Repr

/-- § 13 Abs 1 Satz 1, zweite Alternative: Haben die Angehörigen „einvernehmlich“ zugestimmt? `nein`, sobald eine
    vorhandene Gruppe nicht zugestimmt hat; `ja`, wenn mindestens eine Gruppe vorhanden ist und alle vorhandenen
    zugestimmt haben; `offen`, wenn keine Gruppe vorhanden ist (Lesart, siehe Kopf). -/
def angehoerigeEinvernehmlich (a : Angehoerige) : Wertung :=
  if a.ehegatteOderPartner = .nichtZugestimmt ∨ a.kinder = .nichtZugestimmt ∨ a.eltern = .nichtZugestimmt then .nein
  else if a.ehegatteOderPartner = .nichtVorhanden ∧ a.kinder = .nichtVorhanden ∧ a.eltern = .nichtVorhanden then .offen
  else .ja

/-- (ausgewiesen: entfaltet die Zustimmung der Angehörigen) § 13 Abs 1: Eine einzige vorhandene Gruppe, die nicht zustimmt, sperrt das Einvernehmen. -/
theorem angehoerige_eine_verweigert (a : Angehoerige)
    (h : a.ehegatteOderPartner = .nichtZugestimmt ∨ a.kinder = .nichtZugestimmt ∨ a.eltern = .nichtZugestimmt) :
    angehoerigeEinvernehmlich a = .nein := by
  simp [angehoerigeEinvernehmlich, h]

/-- Tatsachen und Wertungen einer geplanten Privatobduktion. -/
structure Privatobduktion where
  /-- Die verstorbene Person hat bei Lebzeiten einer Obduktion zugestimmt (Abs 1, erste Alternative). -/
  zustimmungZuLebzeiten : Bool
  /-- Die Lage der Angehörigen (Abs 1, zweite Alternative). -/
  angehoerige : Angehoerige
  /-- Die Todesbescheinigung ist ausgestellt (Abs 2 Satz 1). -/
  todesbescheinigungAusgestellt : Bool
  /-- Die Leiche wurde schon auf behördliche Anordnung nach Bundesrecht oder nach § 12 obduziert (Abs 2 Satz 2). -/
  bereitsBehoerdlichObduziert : Bool
  /-- Der Obduzent ist ein in Österreich zur Ausübung des ärztlichen Berufes berechtigter Arzt (Abs 3 Satz 1). -/
  obduzentBerechtigterArzt : Bool
  /-- Die Räume sind „in sanitärer Hinsicht hiefür geeignet“ (Abs 3 Satz 2): Wertung, Pflichtfeld. -/
  raeumeGeeignet : Wertung
  deriving Repr

/-- Abs 1: Zustimmung zu Lebzeiten oder einvernehmliche Zustimmung der Angehörigen. -/
def zustimmungVorhanden (p : Privatobduktion) : Wertung :=
  if p.zustimmungZuLebzeiten then .ja else angehoerigeEinvernehmlich p.angehoerige

/-- § 13 Abs 1 bis 3: Ist die Privatobduktion zulässig? Alle vier Voraussetzungen müssen vorliegen (`und` nach Kleene):
    Zustimmung (Abs 1), Todesbescheinigung und keine frühere behördliche Obduktion (Abs 2), berechtigter Arzt und
    geeignete Räume (Abs 3). Ein feststehendes Hindernis ergibt `nein`, auch wenn eine Wertung offen ist. Annahme: `ja` heißt
    nur, dass die Voraussetzungen des § 13 Abs 1 bis 3 erfüllt sind; von den Pflichten während und nach der Obduktion, die
    § 13 Abs 5 aus § 12 sinngemäß übernimmt, rechnen `mitteilungen` die Mitteilungen und `protokollVollstaendig` den Inhalt
    des Protokolls. -/
def zulaessig (p : Privatobduktion) : Wertung :=
  und (zustimmungVorhanden p)
    (und (ofBool (p.todesbescheinigungAusgestellt && !p.bereitsBehoerdlichObduziert))
      (und (ofBool p.obduzentBerechtigterArzt) p.raeumeGeeignet))

/-- Ein vollständig erfülltes Beispiel: Zustimmung der Ehegattin und der Kinder, kein Elternteil mehr am Leben. -/
def muster : Privatobduktion where
  zustimmungZuLebzeiten := false
  angehoerige := ⟨.zugestimmt, .zugestimmt, .nichtVorhanden⟩
  todesbescheinigungAusgestellt := true
  bereitsBehoerdlichObduziert := false
  obduzentBerechtigterArzt := true
  raeumeGeeignet := .ja

/-- Nicht-Leerheit: Die Privatobduktion kann zulässig sein. -/
theorem muster_zulaessig : zulaessig muster = .ja := by decide

/-- Ausgewiesen (Entfaltung der Definition). § 13 Abs 1: Zustimmung zu Lebzeiten genügt allein, auch wenn die Angehörigen verweigern. -/
theorem lebzeiten_genuegt (p : Privatobduktion) (h : p.zustimmungZuLebzeiten = true) :
    zustimmungVorhanden p = .ja := by
  simp [zustimmungVorhanden, h]

/-- Beispiel zu `lebzeiten_genuegt`: Die Zustimmung bei Lebzeiten trägt die Obduktion, obwohl die Kinder verweigern. -/
theorem lebzeiten_beispiel :
    zulaessig { muster with zustimmungZuLebzeiten := true, angehoerige := ⟨.zugestimmt, .nichtZugestimmt, .nichtVorhanden⟩ }
      = .ja := by decide

/-- § 13 Abs 1: Ohne Zustimmung bei Lebzeiten verweigert ein Kind: nicht zulässig. -/
theorem kind_verweigert :
    zulaessig { muster with angehoerige := ⟨.zugestimmt, .nichtZugestimmt, .nichtVorhanden⟩ } = .nein := by decide

/-- Beispiel zu § 13 Abs 1 (Lesart): Ist keine Angehörigengruppe vorhanden und fehlt die Zustimmung zu Lebzeiten, bleibt es
    beim `muster` (alle übrigen Voraussetzungen erfüllt) offen. -/
theorem keine_angehoerigen_offen :
    zulaessig { muster with angehoerige := ⟨.nichtVorhanden, .nichtVorhanden, .nichtVorhanden⟩ } = .offen := by decide

/-- § 13 Abs 2 Satz 1: Vor Ausstellung der Todesbescheinigung unzulässig, auch bei Zustimmung aller. -/
theorem ohne_todesbescheinigung_unzulaessig :
    zulaessig { muster with todesbescheinigungAusgestellt := false } = .nein := by decide

/-- Beispiel zu § 13 Abs 2 Satz 2: Nach einer behördlichen Obduktion unzulässig. -/
theorem nach_behoerdlicher_obduktion_unzulaessig :
    zulaessig { muster with bereitsBehoerdlichObduziert := true } = .nein := by decide

/-- Beispiel zu § 13 Abs 3 Satz 1: Kein berechtigter Arzt: unzulässig. -/
theorem kein_arzt_unzulaessig :
    zulaessig { muster with obduzentBerechtigterArzt := false } = .nein := by decide

/-- Beispiel zu § 13 Abs 3 Satz 2: Sind die Räume nicht geeignet, ist es unzulässig; sind sie offen, bleibt das Ergebnis offen. -/
theorem raeume_nein_und_offen :
    zulaessig { muster with raeumeGeeignet := .nein } = .nein ∧
    zulaessig { muster with raeumeGeeignet := .offen } = .offen := by decide

/-- Feststehend schlägt offen (für jede Privatobduktion): Fehlt die Todesbescheinigung, ist das Ergebnis „nein“, gleich
    wie die Zustimmung und die Eignung der Räume (auch wenn sie offen sind) ausfallen. -/
theorem privatobduktion_hindernis_schlaegt_offen (p : Privatobduktion) (h : p.todesbescheinigungAusgestellt = false) :
    zulaessig p = .nein := by
  unfold zulaessig
  generalize zustimmungVorhanden p = z
  cases z <;> cases p.raeumeGeeignet <;> simp [h, ofBool, und]

/-- Beispiel zu `privatobduktion_hindernis_schlaegt_offen`: Keine Todesbescheinigung und offene Eignung der Räume: „nein“. -/
theorem hindernis_beispiel :
    zulaessig { muster with todesbescheinigungAusgestellt := false, raeumeGeeignet := .offen } = .nein := by decide

/-! ## § 13 Abs 5 mit § 12 Abs 3, 4 und 8: Pflichten während und nach der Obduktion -/

/-- An wen der Obduzent seine Wahrnehmungen mitteilt. -/
inductive Mitteilungsempfaenger where
  | landespolizeidirektion
  | magistrat
  deriving DecidableEq, Repr

/-- § 12 Abs 3 und 4, sinngemäß (§ 13 Abs 5): die Stellen, denen unverzüglich mitzuteilen ist, wenn im Verlauf der Obduktion
    ein Umstand hervorkommt, der die gerichtliche Obduktion (Abs 3) oder eine Obduktion nach anderen bundesrechtlichen
    Vorschriften (Abs 4) geboten erscheinen lässt. -/
def mitteilungen (gerichtlicheGeboten andereBundesvorschriftGeboten : Bool) : List Mitteilungsempfaenger :=
  (if gerichtlicheGeboten then [.landespolizeidirektion] else []) ++
  (if andereBundesvorschriftGeboten then [.magistrat] else [])

/-- § 12 Abs 3 und 4, sinngemäß: In beiden Fällen ist die Obduktion zu unterbrechen. -/
def zuUnterbrechen (gerichtlicheGeboten andereBundesvorschriftGeboten : Bool) : Bool :=
  gerichtlicheGeboten || andereBundesvorschriftGeboten

/-- Ausgewiesen (Entfaltung der Definitionen). Unterbrochen wird genau dann, wenn jemandem mitzuteilen ist. -/
theorem unterbrechen_gdw_mitteilung (g a : Bool) : zuUnterbrechen g a = true ↔ mitteilungen g a ≠ [] := by
  cases g <;> cases a <;> simp [zuUnterbrechen, mitteilungen]

/-- Beispiel zu § 12 Abs 3 und 4: gerichtliche Obduktion geboten: Landespolizeidirektion; andere Bundesvorschrift: Magistrat. -/
theorem mitteilungen_beispiele :
    mitteilungen true false = [.landespolizeidirektion] ∧ mitteilungen false true = [.magistrat] ∧
    mitteilungen false false = [] := by decide

/-- § 12 Abs 8, sinngemäß: Das Protokoll enthält Identität, Befund, Krankheitsdiagnose und Todesursache und ist vom
    Obduzenten unterfertigt. -/
def protokollVollstaendig (identitaet befund diagnose todesursache unterfertigt : Bool) : Bool :=
  identitaet && befund && diagnose && todesursache && unterfertigt

/-- Beispiel: Ohne Todesursache oder ohne Unterschrift ist das Protokoll unvollständig. -/
theorem protokoll_beispiele :
    protokollVollstaendig true true true true true = true ∧ protokollVollstaendig true true true false true = false ∧
    protokollVollstaendig true true true true false = false := by decide

end AustrianLawLean.WrLBG.Obduktion
