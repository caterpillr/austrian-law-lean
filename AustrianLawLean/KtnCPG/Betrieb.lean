import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Campingplatzgesetz (K-CPG): Abstellplätze, Betreiberpflichten, Platzordnung, Überprüfung und Sperre (§§ 1, 5a, 12 bis 14 K-CPG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Fassung vom 25. Dezember 2026, CC BY 4.0 (Gesetzesnummer `10000040`). Dokumentnummern: § 1
`LKT40015697` (seit 1. Juni 2021), § 5a `LKT40014862` (seit 1. August 2020), § 12 `LKT12000221`, § 13 `LKT40006659` (seit 1. Oktober
2011), § 14 `LKT40014865` (seit 1. August 2020). Frühere Fassung von § 14 (1. Jänner 2014, `LKT40009223`; 1. Oktober 2011,
`LKT40006660`): Überprüfung alle drei Jahre.

Zitate:
* **§ 1 Abs 5:** „Abstellplätze für motorisierte mobile Unterkünfte sind der Bezirksverwaltungsbehörde vor ihrer Inbetriebnahme
  anzuzeigen.“
* **§ 1 Abs 6:** „Abstellplätze für motorisierte mobile Unterkünfte sind für das Abstellen motorisierter mobiler Unterkünfte zum in der
  Regel kurzfristigen Aufenthalt und Nächtigen von mehr als zehn Personen bestimmte Abstellflächen, die sich in einem räumlichen
  Zusammenhang befinden, wenn neben der Stellfläche auch andere infrastrukturelle Leistungen zur Verfügung gestellt werden.“
* **§ 12 Abs 1:** „Der Inhaber der Bewilligung hat für die Campinggäste entweder selbst erreichbar zu sein oder dafür zu sorgen, daß
  eine verläßliche, für den Campingbetrieb verantwortliche Person erreichbar ist.“
* **§ 14 Abs 1:** „Die Bezirksverwaltungsbehörde hat die Campingplätze mindestens alle fünf Jahre vor Beginn der Hauptsaison daraufhin
  zu überprüfen“
* **§ 14 Abs 2 Satz 2:** „Bei der Feststellung von Mängeln, durch die die Sicherheit und Gesundheit der Campinggäste gefährdet werden
  können, hat die Bezirksverwaltungsbehörde den Campingplatz bis zur Behebung des Mangels mit Bescheid zu sperren.“
* **§ 14 Abs 2 Satz 3:** „Eine Sperre hat auch zu erfolgen, wenn dem Mangelbehebungsauftrag nicht oder nicht fristgerecht entsprochen
  wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Regeln über Abstellplätze gelten seit 1. August 2020 (LGBl Nr 68/2020), die Fünfjahresfrist der Überprüfung seit demselben Tag;
vorher drei Jahre (`pruefIntervall`). `anzeigepflichtig` und `abstellplatzMaengel` sagen für Tage vor dem 1. August 2020 nichts,
`mindestinhaltVorhanden` und `massnahme` vor dem 1. Oktober 2011 (§ 13 lautete davor anders, § 14 ist davor nicht gelesen).
`verstoesse` hat keinen Stichtag (heutige Fassung des § 12).

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Norm ‚CampingplatzG Krnt 1970‘, VwGH, 18 Rechtssätze).

* VwGH 93/06/0228, ECLI:AT:VWGH:1993:1993060228.X01: »Die Vorgangsweise nach § 14 Krnt CampingplatzG ("Überprüfung") setzt nämlich
  einen bereits bewilligten Campingplatz voraus.« Für einen ohne Bewilligung betriebenen, bewilligungspflichtigen Platz gilt stattdessen die Sperre nach
  § 15 Abs 2 (`massnahme`, `KtnCPG.Strafen.sperreOhneErlaubnis`).

## Befunde

* **Drei oder fünf Jahre (`intervall_faelle`):** Lief die alte Dreijahresfrist am 1. August 2020 noch (letzte Überprüfung ab 2018),
  gelten fünf Jahre; war sie vor 2020 abgelaufen, drei; für die Überprüfung von 2017 bleibt die Spanne offen.
* **Gefahr sperrt sofort (`sperre_bei_gefahr`):** Ein Mangel, der Sicherheit und Gesundheit gefährden kann, führt zur Sperre, gleich ob
  die Frist zur Behebung noch läuft.
* **Ohne Bewilligung kein Behebungsauftrag (`konsenslos`):** Für einen nicht bewilligten Platz wendet das Modell § 14 nicht an.
* **Ein Abstellplatz für zehn Personen ist keiner (`abstellplatz_grenze`):** Die Anzeigepflicht beginnt bei mehr als zehn Personen und
  setzt andere Leistungen als die Stellfläche voraus.

**Annahmen (Lesarten):** (1) „in der Regel kurzfristig“ ist als Tatsache eingegeben (Feld `kurzfristig`). (2) Die Überprüfungsfrist
zählt das Modell in Jahreszahlen (spätestens im Jahr `letzte + 5`, vor Beginn der Hauptsaison); eine am 1. August 2020 noch laufende
Frist verlängert sich auf fünf Jahre. (3) Die Aufzählung des § 13 Abs 2 steht unter „jedenfalls“: `mindestinhaltVorhanden` prüft nur
die genannten Mindestpunkte, nicht ob alle „notwendigen“ Bedingungen enthalten sind. (4) Die gesperrten Flächen (§ 13 Abs 2 Satz 3)
verlangt das Modell stets; gibt es keine, ist nichts ersichtlich zu machen (Annahme: es gibt solche Flächen).

## Nicht modelliert

§ 5a Abs 4 (§ 14 Abs 2 sinngemäß bei Abstellplätzen) ist über `massnahme` mit `bewilligt := true` anwendbar, ohne eigenen Satz; § 11
Abs 3 (Überprüfung nach der Fertigstellungsanzeige, `KtnCPG.Verfahren`); Hinweistafeln, Beleuchtung und Einfriedung (§ 5);
Sanitäreinrichtungen (§ 4); die Begriffe des § 1 Abs 2 bis 4 (Mobilheim, Zubehör).
-/

-- Modultabelle: §§ 1 Abs 5 und 6, 5a, 12 bis 14 K-CPG, VwGH 93/06/0228 | `abstellplatz_grenze`, `pflichten_ktncpg`, `platzordnung_mindestinhalt_gdw`, `intervall_faelle`, `sperre_bei_gefahr`

namespace AustrianLawLean.KtnCPG.Betrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Abstellplätze für motorisierte mobile Unterkünfte (§§ 1 Abs 5 und 6, 5a) -/

/-- § 1 Abs 6: die Merkmale einer Abstellfläche. -/
structure Flaeche where
  /-- Für das Abstellen motorisierter mobiler Unterkünfte bestimmt. -/
  bestimmtFuerFahrzeuge : Bool
  /-- In der Regel kurzfristiger Aufenthalt und Nächtigen. -/
  kurzfristig : Bool
  /-- Für wie viele Personen bestimmt. -/
  personen : Nat
  /-- Räumlicher Zusammenhang der Flächen. -/
  zusammenhang : Bool
  /-- Neben der Stellfläche andere infrastrukturelle Leistungen. -/
  andereLeistungen : Bool

/-- § 1 Abs 5 und 6: Ist der Platz als Abstellplatz anzuzeigen? `none` vor dem 1. August 2020. -/
def anzeigepflichtig (stichtag : Datum) (f : Flaeche) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 8, 1⟩ then none
  else some (f.bestimmtFuerFahrzeuge && f.kurzfristig && decide (10 < f.personen) && f.zusammenhang && f.andereLeistungen)

/-- Beispiel: Stellplatz für zwölf Personen mit Strom. -/
def musterFlaeche : Flaeche :=
  { bestimmtFuerFahrzeuge := true, kurzfristig := true, personen := 12, zusammenhang := true, andereLeistungen := true }

theorem abstellplatz_grenze :
    anzeigepflichtig ⟨2026, 6, 1⟩ { musterFlaeche with personen := 11 } = some true ∧
      anzeigepflichtig ⟨2026, 6, 1⟩ { musterFlaeche with personen := 10 } = some false ∧
      anzeigepflichtig ⟨2026, 6, 1⟩ { musterFlaeche with andereLeistungen := false } = some false ∧
      anzeigepflichtig ⟨2026, 6, 1⟩ { musterFlaeche with zusammenhang := false } = some false ∧
      anzeigepflichtig ⟨2026, 6, 1⟩ { musterFlaeche with kurzfristig := false } = some false ∧
      anzeigepflichtig ⟨2026, 6, 1⟩ { musterFlaeche with bestimmtFuerFahrzeuge := false } = some false ∧
      anzeigepflichtig ⟨2020, 7, 31⟩ musterFlaeche = none ∧
      anzeigepflichtig ⟨2020, 8, 1⟩ musterFlaeche = some true := by
  decide

/-- § 5a Abs 1 bis 3: die Anforderungen an einen Abstellplatz. -/
inductive Anforderung where
  /-- befestigter Parkplatz -/
  | befestigt
  /-- Sicherheit der Benutzer nicht gefährdet -/
  | sicher
  /-- Nachbarschaft nicht belästigt -/
  | keineBelaestigung
  /-- Leistungen gefahrlos in Anspruch nehmbar -/
  | gefahrlosNutzbar
  /-- Elektrizität und Wasser -/
  | stromUndWasser
  /-- Abwasser- und Abfallentsorgung -/
  | entsorgung
  /-- geeignete Aufsichtsperson -/
  | aufsicht
  deriving DecidableEq, Repr

/-- Alle Anforderungen in der Reihenfolge des Gesetzes. -/
def anforderungen : List Anforderung :=
  [.befestigt, .sicher, .keineBelaestigung, .gefahrlosNutzbar, .stromUndWasser, .entsorgung, .aufsicht]

/-- § 5a: Was fehlt am Tag `stichtag`? Eingabe ist die Liste der erfüllten Anforderungen. `none` vor dem 1. August 2020. -/
def abstellplatzMaengel (stichtag : Datum) (erfuellt : List Anforderung) : Option (List Anforderung) :=
  if Datum.lt stichtag ⟨2020, 8, 1⟩ then none
  else some (anforderungen.filter (fun a => !erfuellt.contains a))

theorem abstellplatz_maengel_beispiele :
    abstellplatzMaengel ⟨2026, 6, 1⟩ anforderungen = some [] ∧ abstellplatzMaengel ⟨2020, 8, 1⟩ [] = some anforderungen ∧
      abstellplatzMaengel ⟨2020, 7, 31⟩ [] = none ∧
      abstellplatzMaengel ⟨2026, 6, 1⟩ [.befestigt, .sicher, .keineBelaestigung, .gefahrlosNutzbar, .stromUndWasser, .entsorgung] =
        some [.aufsicht] := by
  decide

/-! ## Pflichten des Inhabers (§ 12) -/

/-- § 12: die Betriebspflichten. -/
structure Betriebslage where
  /-- Inhaber selbst erreichbar. -/
  inhaberErreichbar : Bool
  /-- verlässliche verantwortliche Person erreichbar. -/
  vertretungErreichbar : Bool
  /-- Name, Aufenthalt (gegebenenfalls Telefon) des Inhabers oder Verantwortlichen angeschlagen. -/
  nameAngeschlagen : Bool
  /-- Telefonnummer des nächsten Arztes angeschlagen. -/
  arztAngeschlagen : Bool
  /-- Anschrift der nächsten Sicherheitsdienststelle angeschlagen. -/
  sicherheitsdienstAngeschlagen : Bool
  /-- Einrichtungen (§§ 4 und 5) betriebsbereit und sauber. -/
  einrichtungenSauber : Bool
  /-- Abfallbehälter regelmäßig entleert. -/
  abfallEntleert : Bool

/-- Welcher Absatz des § 12 verletzt ist. -/
inductive Pflicht where
  /-- Abs 1: Erreichbarkeit -/
  | erreichbarkeit
  /-- Abs 2: Aushang -/
  | aushang
  /-- Abs 3: Sauberkeit und Entleerung -/
  | sauberkeit
  deriving DecidableEq, Repr

/-- § 12: Die verletzten Absätze. -/
def verstoesse (l : Betriebslage) : List Pflicht :=
  (if l.inhaberErreichbar || l.vertretungErreichbar then [] else [.erreichbarkeit]) ++
  (if l.nameAngeschlagen && l.arztAngeschlagen && l.sicherheitsdienstAngeschlagen then [] else [.aushang]) ++
  (if l.einrichtungenSauber && l.abfallEntleert then [] else [.sauberkeit])

/-- Beispiel: ordentlicher Betrieb mit Vertretung. -/
def musterBetrieb : Betriebslage :=
  { inhaberErreichbar := false, vertretungErreichbar := true, nameAngeschlagen := true, arztAngeschlagen := true,
    sicherheitsdienstAngeschlagen := true, einrichtungenSauber := true, abfallEntleert := true }

theorem pflichten_ktncpg :
    verstoesse musterBetrieb = [] ∧ verstoesse { musterBetrieb with vertretungErreichbar := false } = [.erreichbarkeit] ∧
      verstoesse { musterBetrieb with vertretungErreichbar := false, inhaberErreichbar := true } = [] ∧
      verstoesse { musterBetrieb with arztAngeschlagen := false } = [.aushang] ∧
      verstoesse { musterBetrieb with nameAngeschlagen := false } = [.aushang] ∧
      verstoesse { musterBetrieb with sicherheitsdienstAngeschlagen := false } = [.aushang] ∧
      verstoesse { musterBetrieb with einrichtungenSauber := false } = [.sauberkeit] ∧
      verstoesse { musterBetrieb with abfallEntleert := false } = [.sauberkeit] := by
  decide

/-! ## Platzordnung (§ 13) -/

/-- § 13 Abs 2 und 3: was die Platzordnung enthalten muss. -/
inductive Inhalt where
  /-- An- und Abmeldung -/
  | anmeldung
  /-- Höhe des Entgelts -/
  | entgelt
  /-- Art und Ausmaß der Benützung der Einrichtungen -/
  | benuetzung
  /-- Unterlassung störenden Lärms -/
  | laerm
  /-- Dauer der Ruhezeiten -/
  | ruhezeiten
  /-- zulässige Höchstzahl der Gäste -/
  | hoechstzahl
  /-- Flächen, die nicht als Lagerplätze benützt werden dürfen -/
  | gesperrteFlaechen
  /-- Verhalten im Brandfall -/
  | brandfall
  /-- Verhalten bei Elementarereignissen -/
  | elementarereignisse
  deriving DecidableEq, Repr

/-- Alle Pflichtinhalte. -/
def pflichtinhalte : List Inhalt :=
  [.anmeldung, .entgelt, .benuetzung, .laerm, .ruhezeiten, .hoechstzahl, .gesperrteFlaechen, .brandfall, .elementarereignisse]

/-- Eine Platzordnung: erlassen, ihr Inhalt, und wie sie bekannt gemacht ist. -/
structure Platzordnung where
  /-- erlassen. -/
  erlassen : Bool
  /-- enthaltene Punkte. -/
  inhalte : List Inhalt
  /-- an leicht zugänglicher Stelle sichtbar angeschlagen. -/
  angeschlagen : Bool
  /-- jedem Inhaber eines Lagerplatzes ausgehändigt. -/
  ausgehaendigt : Bool

/-- § 13 Abs 1 bis 3: Ist sie erlassen, angeschlagen oder ausgehändigt und enthält sie alle ausdrücklich genannten Punkte? Das ist
    notwendig, nicht hinreichend (§ 13 Abs 2: „jedenfalls“). `none` vor dem 1. Oktober 2011. -/
def mindestinhaltVorhanden (stichtag : Datum) (p : Platzordnung) : Option Bool :=
  if Datum.lt stichtag ⟨2011, 10, 1⟩ then none
  else some (p.erlassen && (p.angeschlagen || p.ausgehaendigt) && pflichtinhalte.all (fun i => p.inhalte.contains i))

/-- Der Mindestinhalt liegt genau dann vor, wenn die Platzordnung erlassen, auf einem der beiden Wege bekannt gemacht und in den
    genannten Punkten lückenlos ist. -/
theorem platzordnung_mindestinhalt_gdw (t : Datum) (ht : Datum.lt t ⟨2011, 10, 1⟩ = false) (p : Platzordnung) :
    mindestinhaltVorhanden t p = some true ↔
      p.erlassen = true ∧ (p.angeschlagen = true ∨ p.ausgehaendigt = true) ∧ ∀ i ∈ pflichtinhalte, i ∈ p.inhalte := by
  simp [mindestinhaltVorhanden, ht, and_assoc]

/-- Beispiel: alles drin, nur ausgehändigt. -/
def musterOrdnung : Platzordnung :=
  { erlassen := true, inhalte := pflichtinhalte, angeschlagen := false, ausgehaendigt := true }

theorem platzordnung_beispiele :
    mindestinhaltVorhanden ⟨2026, 6, 1⟩ musterOrdnung = some true ∧
      mindestinhaltVorhanden ⟨2026, 6, 1⟩ { musterOrdnung with ausgehaendigt := false, angeschlagen := true } = some true ∧
      mindestinhaltVorhanden ⟨2026, 6, 1⟩ { musterOrdnung with ausgehaendigt := false } = some false ∧
      mindestinhaltVorhanden ⟨2026, 6, 1⟩ { musterOrdnung with erlassen := false } = some false ∧
      mindestinhaltVorhanden ⟨2026, 6, 1⟩ { musterOrdnung with inhalte := [.anmeldung, .entgelt, .benuetzung, .laerm, .ruhezeiten,
        .hoechstzahl, .gesperrteFlaechen, .brandfall] } = some false ∧
      mindestinhaltVorhanden ⟨2011, 9, 30⟩ musterOrdnung = none ∧ mindestinhaltVorhanden ⟨2011, 10, 1⟩ musterOrdnung = some true := by
  decide

/-! ## Überprüfung und Sperre (§ 14) -/

/-- Spätestes Jahr der nächsten Überprüfung: ein Jahr steht fest, oder eine Spanne (Übergang 2020). -/
inductive Faellig where
  /-- spätestens in diesem Jahr -/
  | bis (jahr : Nat)
  /-- je nach Übergang spätestens im früheren oder im späteren Jahr -/
  | offen (frueh spaet : Nat)
  deriving DecidableEq, Repr

/-- § 14 Abs 1: letzte Überprüfung im Jahr `letzte`. Endete die alte Dreijahresfrist vor 2020, gilt sie. Lief sie am 1. August 2020
    noch (ab 2018), gelten fünf Jahre. 2017: Die Frist endete 2020, vor oder nach dem Stichtag, offen. `none`: Überprüfung vor 2012 (Fassung davor nicht gelesen). -/
def pruefIntervall (letzte : Nat) : Option Faellig :=
  if letzte < 2012 then none
  else if letzte + 3 < 2020 then some (.bis (letzte + 3))
  else if letzte < 2018 then some (.offen (letzte + 3) (letzte + 5))
  else some (.bis (letzte + 5))

theorem intervall_faelle :
    pruefIntervall 2011 = none ∧ pruefIntervall 2012 = some (.bis 2015) ∧ pruefIntervall 2016 = some (.bis 2019) ∧
      pruefIntervall 2017 = some (.offen 2020 2022) ∧ pruefIntervall 2018 = some (.bis 2023) ∧
      pruefIntervall 2020 = some (.bis 2025) ∧
      pruefIntervall 2021 = some (.bis 2026) := by
  decide

/-- Was die Behörde nach einer Beanstandung tun muss. -/
inductive Massnahme where
  /-- nichts zu veranlassen -/
  | keine
  /-- Behebungsauftrag mit angemessener Frist -/
  | auftrag
  /-- Behebungsauftrag und Sperre bis zur Behebung -/
  | auftragUndSperre
  /-- Sperre wegen versäumten Auftrags, ohne neue Beanstandung -/
  | sperre
  /-- § 14 gilt nicht: nicht bewilligter Platz (zur Sperre siehe § 15 Abs 2) -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- Befund einer Überprüfung. -/
structure Befund where
  /-- wirksam bewilligter Platz (eine nach § 10 Abs 1 unwirksam gewordene Bewilligung zählt nicht). -/
  bewilligt : Bool
  /-- Grund zur Beanstandung. -/
  beanstandung : Bool
  /-- Mängel, die Sicherheit und Gesundheit gefährden können (Tatfrage, als Eingabe). -/
  gefahr : Bool
  /-- früherer Behebungsauftrag nicht oder nicht fristgerecht erfüllt. -/
  auftragVersaeumt : Bool

/-- § 14 Abs 2 (VwGH 93/06/0228 zum Bewilligungserfordernis). Ein gefährdender Mangel ist selbst Grund zur Beanstandung.
    `none` vor dem 1. Oktober 2011. -/
def massnahme (stichtag : Datum) (b : Befund) : Option Massnahme :=
  if Datum.lt stichtag ⟨2011, 10, 1⟩ then none
  else some <|
    if !b.bewilligt then .nichtAnwendbar
    else if b.gefahr then .auftragUndSperre
    else if b.auftragVersaeumt then (if b.beanstandung then .auftragUndSperre else .sperre)
    else if b.beanstandung then .auftrag
    else .keine

/-- § 14 Abs 2 Satz 2: Bei Gefahr ist zu sperren. -/
theorem sperre_bei_gefahr (t : Datum) (ht : Datum.lt t ⟨2011, 10, 1⟩ = false) (b : Befund) (hb : b.bewilligt = true)
    (g : b.gefahr = true) : massnahme t b = some .auftragUndSperre := by
  unfold massnahme
  simp [ht, hb, g]

example : massnahme ⟨2026, 6, 1⟩ { bewilligt := true, beanstandung := true, gefahr := true, auftragVersaeumt := false } =
    some .auftragUndSperre :=
  sperre_bei_gefahr _ (by decide) _ rfl rfl

theorem konsenslos :
    massnahme ⟨2026, 6, 1⟩ { bewilligt := false, beanstandung := true, gefahr := true, auftragVersaeumt := false } =
      some .nichtAnwendbar := by
  decide

theorem massnahme_faelle :
    massnahme ⟨2026, 6, 1⟩ { bewilligt := true, beanstandung := true, gefahr := false, auftragVersaeumt := false } = some .auftrag ∧
      massnahme ⟨2026, 6, 1⟩ { bewilligt := true, beanstandung := false, gefahr := false, auftragVersaeumt := true } = some .sperre ∧
      massnahme ⟨2026, 6, 1⟩ { bewilligt := true, beanstandung := true, gefahr := false, auftragVersaeumt := true } =
        some .auftragUndSperre ∧
      massnahme ⟨2026, 6, 1⟩ { bewilligt := true, beanstandung := false, gefahr := false, auftragVersaeumt := false } = some .keine ∧
      massnahme ⟨2011, 9, 30⟩ { bewilligt := true, beanstandung := true, gefahr := true, auftragVersaeumt := false } = none ∧
      massnahme ⟨2011, 10, 1⟩ { bewilligt := true, beanstandung := true, gefahr := false, auftragVersaeumt := false } =
        some .auftrag := by
  decide

end AustrianLawLean.KtnCPG.Betrieb
