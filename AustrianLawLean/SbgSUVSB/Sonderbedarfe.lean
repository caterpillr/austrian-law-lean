import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Sozialunterstützungsverordnung-Sonderbedarfe (Gesetzesnummer 20001295)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Sozialunterstützungsverordnung-Sonderbedarfe (Gesetzesnummer `20001295`), Stand 31. Dezember 2026.
Dokumentnummern je Paragraph: § 1 `LSB40029271` (seit 9. Mai 2025), § 3 `LSB40024583`, § 4 `LSB40024584`,
§ 5 `LSB40026982` (seit 19. Jänner 2023), § 6 `LSB40024586`, § 7 `LSB40024587`, § 9 `LSB40029272` (seit 9. Mai 2025).
Frühere Fassungen (RIS, gelesen): § 1 (`LSB40024581`, bis 8. Mai 2025) unterscheidet sich nur im Verweis (§ 7 Abs 1 Z 4 SUG); § 5 (`LSB40024585`, bis 18. Jänner 2023) unterscheidet sich nur in der Spalte Tamsweg der Anmietungsobergrenzen. Für Anträge vor Jänner 2023 gibt die Haftungsfunktion `none`, auch für die übrigen Gemeinden.

Zitate (wörtlich in „…“, aus der Fassung oben):
* **§ 1 Abs 2:** „Eine Leistungsgewährung kommt nicht in Betracht, soweit der Sonderbedarf durch die Hilfen für den Lebensunterhalt
  oder den Wohnbedarf, eigenes Einkommen oder Vermögen … gedeckt werden kann.“ Ausnahme von der Heranziehung: „das Dreifache des
  Richtsatzes für Alleinstehende oder -erziehende gemäß § 10 Abs 1 Z 1 SUG je bezugsberechtigter Person nicht übersteigen“ (Z 1),
  „bei Sonderbedarfen nach § 4 Abs 1 Z 2“ (Z 2).
* **§ 3:** „bis zu 62,5 % des Richtsatzes gemäß § 10 Abs 1 Z 1 SUG je Kind“; Ansuchen „nur im Entbindungsmonat und darauf folgenden Monat“.
* **§ 4 Abs 2:** „bis zur Höhe des Richtsatzes gemäß § 10 Abs 1 Z 3 SUG“; Ansuchen „nur in der Zeit von 1. Juli bis 31. Oktober des
  jeweiligen Kalenderjahres“.
* **§ 5 Abs 2:** „wenn das Kosten auslösende Rechtsgeschäft vor der Leistungszusage der zuständigen Bezirksverwaltungsbehörde bereits
  zustande gekommen ist“.
* **§ 5 Abs 4 Z 2:** „die Miete inklusive Betriebskosten die folgenden Anmietungsobergrenzen nicht übersteigt“ (Tabelle nach Gemeinde
  und „Personen im Haushalt“, Zeile „ab 12“).
* **§ 6 Abs 3 Z 1:** „Haushaltskleingeräte (Bügeleisen, Toaster udgl) und Raumheizkleingeräte (Heizstrahler udgl)“ sind ausgeschlossen.
* **§ 7:** „nur dann gewährt werden, wenn dadurch eine soziale Gefährdung oder eine ansonsten unbehebbare Obdach- oder
  Wohnungslosigkeit verhindert oder beendet werden kann“.
* **§ 9 Abs 1:** „§ 5 Abs 4 in der Fassung der Verordnung LGBl Nr 4/2023 tritt mit 19. Jänner 2023 in Kraft und gilt für Anträge auf
  Haftungsübernahmen, die ab dem Monat Jänner 2023 eingebracht werden.“

Rechtsprechung: keine Entscheidung zu dieser Verordnung gefunden (Suche nach dem Titel bei Vwgh, Lvwg und Vfgh ohne Treffer).

Annahmen:
* Beträge in Cent (`Nat`). Der Richtsatz nach § 10 SUG steht nicht in dieser Verordnung und ist Eingabe.
* Das Vermögen nach § 1 Abs 2 ist eine Tatsache der Eingabe. Die Regel gilt in der Fassung ab 9. Mai 2025 und in der früheren gleich.
* Die Wertungen der Voraussetzungen nach § 5 Abs 4 Z 1 (angemessene Kaution) und Z 3 (positive Prognose) sind Eingaben mit der
  Voreinstellung `offen`; das Modell rechnet nur Z 2.
* Sind Ersparnisse nicht über dem Dreifachen, gilt nach § 1 Abs 2 Z 1 keine Heranziehung. Darüber gilt die allgemeine Regel des
  SUG (§ 7 Abs 1 Z 6), die nicht in dieser Verordnung steht: das Ergebnis ist `offen`.
* Leistungen sind Ermessen („können gewährt werden“); das Modell gibt deshalb nur Ausschlüsse und Höchstbeträge, nie einen Anspruch.

## Geltungsbeginn

Die Verordnung gilt seit 1. Jänner 2021 (§ 8). Vor diesem Tag galt die Mindestsicherungsverordnung-Sonderbedarfe (LGBl Nr 29/2011, § 8, nicht gelesen); für Daten davor sagt das Modell nichts. Die Ersparnisregel des § 1 Abs 2 gilt in der Fassung ab 9. Mai 2025 (§ 9 Abs 2); die frühere Fassung (LSB40024581) unterscheidet sich nur im Verweis auf § 7 Abs 1 Z 4 statt Z 6 SUG, der Regelgehalt ist gleich (Lesung des RIS-Textes). Die Haftung nach § 5 Abs 4 gibt `haftungUebernehmbar` nur für Anträge ab Jänner 2023 (§ 9 Abs 1).

## Spannungen

Keine.

## Befunde

* Ab zwölf Personen bleibt die Anmietungsobergrenze gleich (Satz `ueber_zwoelf_gleich`). Bei zwei Personen liegt sie in jeder
  Gemeinde über der bei einer Person (Satz `zwei_ueber_eins`).
* Die Geburtsleistung von 62,5 % ist exakt nur bei einem durch 8 teilbaren Vielfachen des Richtsatzes (`geburtHoechstbetragJeKind`);
  der Text rundet nicht, also ist der Rest `none`.
* Die Haftungsübernahme nach § 5 Abs 4 schließt die Obergrenze als feststehenden Ausschluss ein: Eine Miete über der Grenze
  ergibt `nein`, auch wenn Kaution und Prognose offen sind (`miete_ueber_grenze_nein`). Anmietung, Bezug der Hilfen und Zusage sind
  eigene Eingaben derselben Funktion.

## Nicht modelliert

* § 1 Abs 1 (Leistung als Träger von Privatrechten, kein Rechtsanspruch): Befund, kein Rechenwert.
* § 1 Abs 3 (pfandrechtliche Sicherstellung im Grundbuch) und § 1 Abs 4 (nur auf Ansuchen): Voraussetzungen ohne Rechenwert.
* § 2 (nur Sachleistungen, einmalig oder wiederkehrend): Form, kein Betrag.
* § 4 Abs 3 (Kinderbetreuung bis zur tatsächlichen Höhe der Kosten, Tagesbetreuung oder Tageseltern): Ermessen.
* § 5 Abs 4 Schlussteil (Abhängigmachung von der Schadloshaltung) und Abs 1 bis 3 als Ermessensleistung ohne Betrag außer dem
  Höchstbetrag des § 5 Abs 3. § 5 Abs 3 nennt „notwendige“ und „angemessene“ Übersiedlungskosten als Bedingungen: das Modell rechnet nur
  den Deckel (`uebersiedlungBetrag`), nicht die Bedingungen.
* § 5 Abs 5 Angemessenheit der Provision und der „zwingend zu erwerbende“ Genossenschaftsanteil: nicht geprüft; `provisionMoeglich` gibt nur
  die Notwendigkeit der Anmietung und die Voraussetzungen des Abs 4 wieder.
* § 4 Abs 2 (Schulmittel): Minderjährigkeit, Besuch einer Schule außer Berufsschule, einmal jährlich und der Höchstbetrag Richtsatz Z 3 sind
  nicht modelliert; `schulmittelAntragszeit` gibt nur das Zeitfenster.
* § 1 Abs 1 (Hilfen für den Lebensunterhalt und Wohnbedarf nach dem SUG als Voraussetzung) gilt nur als Eingabe der Haftung.
* § 6 Abs 2 (Reparaturen, Wartungen und Überprüfungen von Heizungsanlagen): nicht modelliert. § 6 Abs 1 Satz 2 (andere Geräte in besonders berücksichtigungswürdigen Fällen): `offen`.
* § 7 Satz 1 als Ganzes: die Bedingung ist durchgereicht, die Gefährdung selbst ist eine Wertung der Eingabe.
* § 9 Abs 2 Fassung von § 1 Abs 2 vor dem 9. Mai 2025: nicht gelesen. Verschiebung des Fristendes: `schulmittelAntragszeit` und `geburtAntragFrist` nehmen die Regel des § 33 Abs 2 AVG oder keine Verschiebung (Lesart) und geben dazwischen `offen`; § 903 ABGB ist nicht erwogen.

-/

-- Modultabelle: §§ 1 bis 7 und 9 Sonderbedarfe Salzburg (Ersparnisregel, Geburt, Schulmittel, Wohnraum, Anmietungsobergrenzen, Hausrat, Beibehaltung) | `heranziehungUnterbleibt`, `haftungUebernehmbar`, `zwei_ueber_eins`

namespace AustrianLawLean.SbgSUVSB

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-- Die sechs Gemeinden der Tabelle des § 5 Abs 4 Z 2, in der Spaltenfolge des Textes. -/
inductive Gemeinde where
  /-- Stadt Salzburg. -/
  | stadtSalzburg
  /-- Salzburg-Umgebung. -/
  | salzburgUmgebung
  /-- Hallein. -/
  | hallein
  /-- St Johann im Pongau. -/
  | stJohannImPongau
  /-- Zell am See. -/
  | zellAmSee
  /-- Tamsweg. -/
  | tamsweg
  deriving DecidableEq, Repr

/-- Spalte der Gemeinde in der Tabelle. -/
def Gemeinde.spalte : Gemeinde → Nat
  | .stadtSalzburg => 0
  | .salzburgUmgebung => 1
  | .hallein => 2
  | .stJohannImPongau => 3
  | .zellAmSee => 4
  | .tamsweg => 5

/-- Die Tabelle des § 5 Abs 4 Z 2 in Cent. Zeile `k` gilt für `k` Personen im Haushalt (1 bis 11), die letzte Zeile für „ab 12“. -/
def zeilen : List (List Nat) :=
  [ [49500, 48400, 47300, 45650, 45650, 44000],
    [58500, 57200, 55900, 53950, 53950, 52000],
    [72000, 70400, 68800, 66400, 66400, 64000],
    [81000, 79200, 77400, 74700, 74700, 72000],
    [90000, 88000, 86000, 83000, 83000, 80000],
    [99000, 96800, 94600, 91300, 91300, 88000],
    [103500, 101200, 98900, 95450, 95450, 92000],
    [108000, 105600, 103200, 99600, 99600, 96000],
    [112500, 110000, 107500, 103750, 103750, 100000],
    [117000, 114400, 111800, 107900, 107900, 104000],
    [121500, 118800, 116100, 112050, 112050, 108000],
    [126000, 123200, 120400, 116200, 116200, 112000] ]

/-- Anmietungsobergrenze inklusive Betriebskosten in Cent (§ 5 Abs 4 Z 2). `none` bei null Personen. -/
def anmietungsobergrenze (g : Gemeinde) (personen : Nat) : Option Nat :=
  if personen = 0 then none else
    ((zeilen.getD (min personen 12 - 1) []).drop g.spalte).head?

/-- **Satz (ab zwölf Personen):** Für zwölf und mehr Personen gilt dieselbe Zeile „ab 12“. -/
theorem ueber_zwoelf_gleich (g : Gemeinde) (p : Nat) (h : 12 ≤ p) :
    anmietungsobergrenze g p = anmietungsobergrenze g 12 := by
  unfold anmietungsobergrenze
  have hp : p ≠ 0 := by omega
  simp [hp, Nat.min_eq_right h]

/-- **Satz (zwei gegen eine Person):** In jeder Gemeinde ist die Obergrenze bei zwei Personen höher als bei einer. -/
theorem zwei_ueber_eins (g : Gemeinde) :
    (anmietungsobergrenze g 1).getD 0 < (anmietungsobergrenze g 2).getD 0 := by
  cases g <;> decide

example : anmietungsobergrenze .stadtSalzburg 2 = some 58500 := by decide
example : anmietungsobergrenze .tamsweg 15 = anmietungsobergrenze .tamsweg 12 := by decide
example : anmietungsobergrenze .hallein 0 = none := by decide

/-- Ob die Miete inklusive Betriebskosten die Obergrenze nicht übersteigt (§ 5 Abs 4 Z 2). `none`: keine Person im Haushalt. -/
def mieteImRahmen (g : Gemeinde) (personen miete : Nat) : Option Bool :=
  (anmietungsobergrenze g personen).map (fun o => decide (miete ≤ o))

/-- Die Fassung des § 5 Abs 4 gilt für Anträge ab dem Monat Jänner 2023 (§ 9 Abs 1). -/
def fassung2023 (antrag : Datum) : Bool := Datum.le ⟨2023, 1, 1⟩ antrag

/-- Haftungsübernahme für die Kaution nach § 5 Abs 4. Voraussetzungen des Textes: Z 1 angemessene Kaution und Z 3 positive Prognose
    (Wertungen), Z 2 Miete im Rahmen (gerechnet), dazu die Anmietung als notwendig (§ 5 Abs 4 Eingang), der Bezug von Hilfen nach dem SUG
    (§ 1 Abs 1) und die Zusage (§ 5 Abs 2: ein Rechtsgeschäft vor der Zusage schließt aus). `nein`, sobald Z 2 oder die Zusage es ausschließt;
    sonst `und` aller Wertungen. `none`: Antrag vor Jänner 2023 (frühere Fassung nicht gelesen) oder keine Person im Haushalt. -/
def haftungUebernehmbar (antrag : Datum) (g : Gemeinde) (personen miete : Nat) (vorZusage : Bool)
    (anmietungNotwendig hilfenBezug kautionAngemessen prognose : Wertung) : Option Wertung :=
  if fassung2023 antrag then
    match mieteImRahmen g personen miete with
    | none => none
    | some false => some nein
    | some true =>
      if vorZusage then some nein
      else some (und (und anmietungNotwendig hilfenBezug) (und kautionAngemessen prognose))
  else none

/-- **Satz (Obergrenze schließt aus):** Ist die Miete über der Grenze und gilt die Fassung, ist die Haftung `nein`, egal wie
    Kaution und Prognose stehen. -/
theorem miete_ueber_grenze_nein (antrag : Datum) (g : Gemeinde) (p miete : Nat) (vz : Bool) (n b k pr : Wertung)
    (hf : fassung2023 antrag = true) (hm : mieteImRahmen g p miete = some false) :
    haftungUebernehmbar antrag g p miete vz n b k pr = some nein := by
  unfold haftungUebernehmbar
  simp [hf, hm]

/-- Fassung vor Jänner 2023: keine Aussage (`none`), auch wenn die Miete im Rahmen liegt. -/
theorem haftung_vor_2023_none (antrag : Datum) (g : Gemeinde) (p miete : Nat) (vz : Bool) (n b k pr : Wertung)
    (hf : fassung2023 antrag = false) :
    haftungUebernehmbar antrag g p miete vz n b k pr = none := by
  unfold haftungUebernehmbar
  simp [hf]

example : haftungUebernehmbar ⟨2026, 3, 1⟩ .stadtSalzburg 2 58500 false ja ja ja ja = some ja := by decide
example : haftungUebernehmbar ⟨2026, 3, 1⟩ .stadtSalzburg 2 58501 false ja ja ja ja = some nein := by decide
example : haftungUebernehmbar ⟨2026, 3, 1⟩ .stadtSalzburg 2 58500 true ja ja ja ja = some nein := by decide
example : haftungUebernehmbar ⟨2026, 3, 1⟩ .stadtSalzburg 2 58500 false ja nein ja ja = some nein := by decide
example : haftungUebernehmbar ⟨2026, 3, 1⟩ .stadtSalzburg 2 58500 false ja ja ja offen = some offen := by decide
example : haftungUebernehmbar ⟨2022, 12, 31⟩ .stadtSalzburg 2 58500 false ja ja ja ja = none := by decide
example : haftungUebernehmbar ⟨2023, 1, 1⟩ .tamsweg 1 44000 false ja ja ja offen = some offen := by decide

/-- Vermittlungsprovision und Genossenschaftsanteile (§ 5 Abs 5): nur wenn die Anmietung notwendig ist und Abs 4 erfüllt ist. -/
def provisionMoeglich (notwendig : Bool) (abs4 : Option Wertung) : Option Wertung :=
  abs4.map (fun w => und (ofBool notwendig) w)

example : provisionMoeglich false (some ja) = some nein := by decide
example : provisionMoeglich true (some offen) = some offen := by decide

/-- Art des Sonderbedarfs, nach der § 1 Abs 2 die Heranziehung des Vermögens regelt. -/
inductive Sonderbedarf where
  /-- Geburt eines Kindes (§ 3). -/
  | geburt
  /-- Schulmittel (§ 4 Abs 1 Z 1). -/
  | schulmittel
  /-- Kinderbetreuungskosten (§ 4 Abs 1 Z 2). -/
  | kinderbetreuung
  /-- Wohnraum, Hausrat, Beibehaltung (§§ 5 bis 7): keine Ausnahme in dieser Verordnung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Heranziehung von Ersparnissen und sonstigem Vermögen unterbleibt (§ 1 Abs 2 Z 1 und 2): `ja`. Bei Geburt und Schulmitteln
    nur bis zum Dreifachen des Richtsatzes je bezugsberechtigter Person, bei Kinderbetreuung immer; sonst gilt die allgemeine
    Regel des SUG, also `offen`. -/
def heranziehungUnterbleibt (art : Sonderbedarf) (vermoegen richtsatz personen : Nat) : Wertung :=
  match art with
  | .kinderbetreuung => ja
  | .geburt | .schulmittel => if vermoegen ≤ 3 * richtsatz * personen then ja else offen
  | .sonstige => offen

/-- **Satz (Dreifaches des Richtsatzes):** Bei der Geburt ist die Heranziehung bis zum Dreifachen des Richtsatzes je Person ausgeschlossen
    (`ja`); darüber gilt die allgemeine SUG-Regel (`offen`). Die Grenze selbst gehört noch zur Ausnahme. -/
theorem geburt_schwelle (v r n : Nat) :
    heranziehungUnterbleibt .geburt v r n = (if v ≤ 3 * r * n then ja else offen) := by
  unfold heranziehungUnterbleibt
  simp

example : heranziehungUnterbleibt .geburt 30000 10000 1 = ja := by decide
example : heranziehungUnterbleibt .geburt 30001 10000 1 = offen := by decide
example : heranziehungUnterbleibt .kinderbetreuung 999999 10000 1 = ja := by decide

/-- Geburtsleistung als Höchstbetrag je Kind in Cent: 62,5 % des Richtsatzes (`5/8`). Der Text rundet nicht; ohne Rest in Cent `none`. -/
def geburtHoechstbetragJeKind (richtsatz : Nat) : Option Nat :=
  if (richtsatz * 5) % 8 = 0 then some (richtsatz * 5 / 8) else none

example : geburtHoechstbetragJeKind 40000 = some 25000 := by decide
example : geburtHoechstbetragJeKind 1001 = none := by decide

/-- Der letzte Tag eines Monats (Jahr, Monat). -/
def letzterTag (j m : Nat) : Datum := ⟨j, m, Datum.tageImMonat j m⟩

/-- Ansuchen für die Geburtsleistung nur im Entbindungsmonat und im folgenden Monat (§ 3 Satz 2). Vor dem Entbindungsmonat `nein`; für
    Geburten vor 1. Jänner 2021 (Fassung ab diesem Tag, § 8) `none`.
    Danach gilt das Ende des Folgemonats, und zwar wie in `AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`: fällt es auf einen Samstag, Sonntag oder
    Feiertag, ist ein Antrag am nächsten Werktag `offen` (ob § 33 Abs 2 AVG gilt, sagt der Text nicht). Der Kalender reicht für 2026 bis 2027. -/
def geburtAntragFrist (geburt antrag : Datum) : Option Wertung :=
  if Datum.lt geburt ⟨2021, 1, 1⟩ = true then none
  else if antrag.jahr * 12 + antrag.monat < geburt.jahr * 12 + geburt.monat then some nein
  else
    let folge := if geburt.monat = 12 then (geburt.jahr + 1, 1) else (geburt.jahr, geburt.monat + 1)
    some (AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (letzterTag folge.1 folge.2) antrag)

/-- Ansuchen für Schulmittel nur vom 1. Juli bis 31. Oktober des Kalenderjahres (§ 4 Abs 2 Satz 2). Vor dem 1. Juli `nein`. Danach
    gilt dasselbe wie bei der Geburt: fällt der 31. Oktober auf einen freien Tag, ist der Antrag bis zum nächsten Werktag `offen`,
    danach `nein`. Der Kalender reicht für 2026 bis 2027. -/
def schulmittelAntragszeit (antrag : Datum) : Wertung :=
  if Datum.le antrag ⟨antrag.jahr, 6, 30⟩ then nein
  else AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ⟨antrag.jahr, 10, 31⟩ antrag

example : schulmittelAntragszeit ⟨2026, 6, 30⟩ = nein := by decide
example : schulmittelAntragszeit ⟨2026, 7, 1⟩ = ja := by decide
example : schulmittelAntragszeit ⟨2026, 10, 30⟩ = ja := by decide
example : schulmittelAntragszeit ⟨2026, 10, 31⟩ = ja := by decide
example : schulmittelAntragszeit ⟨2026, 11, 1⟩ = offen := by decide
example : schulmittelAntragszeit ⟨2026, 11, 3⟩ = nein := by decide

/-- Wohnraumleistungen (§ 5 Abs 1 bis 3) sind ausgeschlossen, wenn das Rechtsgeschäft vor der Leistungszusage zustande kam (§ 5 Abs 2);
    sonst kann die Leistung gewährt werden (Ermessen), also `offen`. -/
def wohnraumLeistung (rechtsgeschaeftVorZusage : Bool) : Wertung :=
  if rechtsgeschaeftVorZusage then nein else offen

/-- Übersiedlungskosten höchstens bis zum Richtsatz (§ 5 Abs 3). -/
def uebersiedlungBetrag (kosten richtsatz : Nat) : Nat := min kosten richtsatz

/-- **Satz (Deckel):** Die Übersiedlungsleistung überschreitet den Richtsatz nie. -/
theorem uebersiedlung_hoechstens_richtsatz (k r : Nat) : uebersiedlungBetrag k r ≤ r := by
  unfold uebersiedlungBetrag
  omega

example : uebersiedlungBetrag 90000 50000 = 50000 := by decide
example : uebersiedlungBetrag 30000 50000 = 30000 := by decide

/-- Gerät nach § 6 Abs 1 und 3: Kochherd, Backrohr, Waschmaschine und Kühlschrank nennt der Text als unerlässlich; Kleingeräte
    (Bügeleisen, Toaster, Heizstrahler) sind ausgeschlossen (Abs 3 Z 1); andere Geräte nur bei besonderen Umständen. -/
inductive Geraet where
  /-- Kochherd oder Kochplatte (§ 6 Abs 1 Z 1). -/
  | herd
  /-- Backrohr (§ 6 Abs 1 Z 2). -/
  | backrohr
  /-- Waschmaschine (§ 6 Abs 1 Z 3). -/
  | waschmaschine
  /-- Kühlschrank (§ 6 Abs 1 Z 4). -/
  | kuehlschrank
  /-- Haushaltskleingerät oder Raumheizkleingerät (§ 6 Abs 3 Z 1). -/
  | kleingeraet
  /-- Anderes Haushaltsgerät (§ 6 Abs 1 Schlussteil). -/
  | anderes
  deriving DecidableEq, Repr

/-- Ob ein Gerät zu den unerlässlichen gehört (§ 6 Abs 1). Eine Waschmaschine gehört nur dazu, wenn keine Gemeinschaftswaschküche
    oder sonstige Wäschewaschgelegenheit vorhanden oder ihre Benützung nicht zumutbar ist. Andere Geräte nur bei besonders berück-
    sichtigungswürdigen Umständen: `offen`. -/
def geraetUnerlaesslich (g : Geraet) (waschgelegenheitZumutbar : Bool) : Wertung :=
  match g with
  | .herd | .backrohr | .kuehlschrank => ja
  | .waschmaschine => ofBool (!waschgelegenheitZumutbar)
  | .kleingeraet => nein
  | .anderes => offen

/-- **Satz (Waschmaschine):** Die Waschmaschine ist genau dann unerlässlich, wenn keine zumutbare Waschgelegenheit da ist. -/
theorem waschmaschine_gdw (z : Bool) : geraetUnerlaesslich .waschmaschine z = ja ↔ z = false := by
  cases z <;> decide

/-- Hausratleistung (§ 6 Abs 1 mit Abs 3): ausgeschlossen vor der Zusage, sonst `und` aus Unerlässlichkeit
    und Kostengünstigkeit (Wertung der Eingabe). -/
def hausratLeistung (g : Geraet) (kostenguenstig : Wertung) (waschgelegenheitZumutbar vorZusage : Bool) : Wertung :=
  if vorZusage then nein else und (geraetUnerlaesslich g waschgelegenheitZumutbar) kostenguenstig

example : hausratLeistung .kleingeraet ja false false = nein := by decide
example : hausratLeistung .waschmaschine ja false false = ja := by decide
example : hausratLeistung .waschmaschine ja true false = nein := by decide
example : hausratLeistung .herd ja false true = nein := by decide

/-- Leistungen für Hausrat nur anteilig, wenn nicht hilfesuchende Personen im gemeinsamen Haushalt leben (§ 6 Abs 4). Die Anteilsrechnung ist nicht
    gerechnet (Rundung nicht geregelt). -/
def nurAnteilig (mitNichtHilfesuchenden : Bool) : Bool := mitNichtHilfesuchenden

example : nurAnteilig true = true := by decide

/-- Beibehaltung von Wohnraum (§ 7): die Gefährdung ist eine notwendige Bedingung ("nur dann"); das Modell gibt die Wertung der Eingabe unverändert
    weiter und sagt nicht, dass sie hinreichend ist. -/
def beibehaltung (gefaehrdungAbwendbar : Wertung) : Wertung := gefaehrdungAbwendbar

example : beibehaltung offen = offen := by decide

end AustrianLawLean.SbgSUVSB
