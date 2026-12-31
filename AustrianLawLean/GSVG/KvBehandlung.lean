import AustrianLawLean.ASVG.Krankenbehandlung133

/-!
# GSVG: Krankenbehandlung, ärztliche Hilfe, Heilmittel und Rezeptgebühr (§§ 90 bis 92)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 90 (`NOR40242782`),
§ 91 (`NOR40265303`), § 92 (`NOR40269477`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

Ergänzend gelesen: GSVG § 418 Abs 3 (`NOR40269484`) und ASVG § 809 Abs 4 (`NOR40269470`).

Zitate:
* **§ 90 Abs 2 GSVG:** „ausreichend und zweckmäßig sein, sie darf jedoch das Maß des Notwendigen nicht überschreiten“.
* **§ 92 Abs 2 GSVG:** „Ein Kostenanteil der/des Versicherten (§ 86) ist nicht einzuheben.“
* **§ 92 Abs 3 GSVG:** „ist als Kostenbeteiligung eine Rezeptgebühr“.
* **§ 418 Abs 3 GSVG:** „Abweichend von § 92 Abs. 3 ist die Rezeptgebühr für das Jahr 2026 nicht zu vervielfachen.“

Gleich lautende Regeln des ASVG sind importiert (`ASVG.Krankenbehandlung133`, `ASVG.Rezeptgebuehr`,
`ASVG.RezeptgebuehrAufwertung`). Die Rezeptgebühr beträgt 2026 7,55 Euro (§ 418 Abs 3) und 2027 7,90 Euro
(BGBl. II Nr. 386/2026). Die Obergrenze (§ 92 Abs 6) steht in den Richtlinien des Dachverbandes; § 809 Abs 4 ASVG
bemisst sie für 2026 bis 2029 mit 2 % bis 1,625 % des jährlichen Nettoeinkommens ohne Sonderzahlungen. Die Richtlinien
selbst wurden nicht gelesen.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (RIS Justiz): `GSVG §90` 11 Treffer (10 gelesen), `§91` 1, `§92` 4, alle gelesen. VwGH, VfGH,
BVwG nicht abgefragt.

* OGH RS0083806 (`ECLI:AT:OGH0002:1989:RS0083806`): »Den Patienten der österreichischen Sozialversicherung können
  vielmehr alle erhältlichen Medikamente verordnet werden« (Volltext des Satzes im Datensatz). Ob das Mittel notwendig
  ist, bleibt Bewertung.
* OGH RS0102470 (`ECLI:AT:OGH0002:1996:RS0102470`): Außenseitermethoden werden ersetzt, »wenn zunächst eine« zumutbare
  anerkannte Behandlung erfolglos blieb; ergänzend zu § 90 Abs 2.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Unionsrecht:** Die VO (EG) 883/2004 wurde nicht gelesen.

## Befunde

* **Für Medikamente fällt kein prozentueller Kostenanteil an, nur die Rezeptgebühr (`gsvg_heilmittel_nie_mehr_als_gebuehr`).**
* **Rezeptgebühr 2026 7,55 Euro, 2027 7,90 Euro (`gsvg_rezeptgebuehr_werte`).**

**Annahmen:** (1) Beträge in Cent, Nettoeinkommen je Jahr. (2) Ärztliche Hilfe nach § 91 gilt im Modell ab der Fassung vom
1. Jänner 2025; davor `offen`.

## Nicht modelliert

@nicht-modelliert p90/abs1/satz1: Einleitung der Aufzählung; die Leistungen rechnen §§ 91 bis 93, `KvAnstalt` und § 99
@nicht-modelliert p90/abs1/lita: Aufzählung der Teile der Krankenbehandlung; die Folgen rechnen die Funktionen zu §§ 91 bis 93
@nicht-modelliert p90/abs1/litd: Verweis auf § 99, gerechnet in `KvAnstalt`
@nicht-modelliert p90/abs2/satz2: Ziele der Krankenbehandlung; Auslegungshilfe ohne eigene Rechtsfolge
@nicht-modelliert p90/abs3/satz3: Anmelde- und Registrierungskosten bei Organbank als Krankenbehandlung; Folge ist die Übernahme, gerechnet zu § 96a in `KvAnstalt`
@nicht-modelliert p91/abs2: Besondere Untersuchungen auch in Krankenanstalten und Kuranstalten; Ort der Erbringung
@nicht-modelliert p91/abs3: Nachweis der Anspruchsberechtigung bei Sachleistung; eine Folge bei Fehlen nennt der Text nicht
@nicht-modelliert p92/abs2/satz1: Abrechnung der Kosten mit Apotheken; keine Folge für die versicherte Person
@nicht-modelliert p92/abs2/z1: Datenmeldung der Apotheken zur Obergrenze; Verwaltungspflicht
@nicht-modelliert p92/abs2/z2: Datenmeldung der Apotheken zur Versorgungsforschung; Verwaltungspflicht
@nicht-modelliert p92/abs3/satz4: Zahlung an die abgebende Stelle; Empfänger, keine Höhe
@nicht-modelliert p92/abs3/satz5: Vermerk der Zahlung auf dem Rezept; Formvorschrift ohne Rechtsfolge
@nicht-modelliert p92/abs6/satz2: Anmerkung 1 des RIS zu den kundgemachten Beträgen, kein Normtext

Keine Rechtsauskunft. Siehe README.

## Mutationstest

`tools/mutiere.py`: Die Überlebenden sind vertauschte Argumente in symmetrischen Verknüpfungen (`ersetztDurchAnstaltspflege`,
`kosmetik`, `angehoerigeOhneAnspruch`); gegen eine geänderte Skala in `obergrenzeErreicht` steht ein Grenzbeispiel.
`rezeptgebuehr` liest die importierte Tabelle und hat keinen gültigen Mutanten.
-/

-- Modultabelle: §§ 90 bis 92 GSVG, § 418 GSVG, OGH RS0083806, RS0102470 | `gsvg_heilmittel_nie_mehr_als_gebuehr`, `gsvg_rezeptgebuehr_werte`, `gsvg_obergrenze_2026`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.KvBehandlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 90: Krankheit -/

/-- § 90 Abs 1 lit c: Anstaltspflege tritt an die Stelle der ärztlichen Hilfe, der Heilmittel und Heilbehelfe, soweit diese
    im Rahmen der Anstaltspflege zu gewähren sind.
    @key p90/abs1/litc -/
def ersetztDurchAnstaltspflege (inAnstaltspflege vonAnstaltZuGewaehren : Wertung) : Wertung :=
  ASVG.Krankenbehandlung133.nichtWaehrendAnstaltspflege inAnstaltspflege vonAnstaltZuGewaehren

/-- § 90 Abs 2 Satz 1: ausreichend, zweckmäßig, nicht über das Notwendige hinaus.
    @key p90/abs2/satz1 -/
def geschuldet (ausreichend zweckmaessig ueberschreitetNotwendiges : Wertung) : Wertung :=
  ASVG.Krankenbehandlung133.geschuldet ausreichend zweckmaessig ueberschreitetNotwendiges

/-- § 90 Abs 3 Satz 1 und 2: kosmetische Behandlung.
    @key p90/abs3/satz1
    @key p90/abs3/satz2 -/
def kosmetik (beseitigtKrankheitszustand arbeitsfaehigkeit berufsgruende : Wertung) : ASVG.Krankenbehandlung133.Kosmetik :=
  ASVG.Krankenbehandlung133.kosmetik beseitigtKrankheitszustand arbeitsfaehigkeit berufsgruende

/-- § 90 Abs 4: Angehörige mit anderem gesetzlichem Anspruch auf Krankenbehandlung haben nach dem GSVG keinen.
    @key p90/abs4 -/
def angehoerigeOhneAnspruch (istAngehoerig andererGesetzlicherAnspruch : Bool) : Bool :=
  ASVG.Krankenbehandlung133.angehoerigeOhneAnspruch istAngehoerig andererGesetzlicherAnspruch

theorem gsvg_krankenbehandlung_grenzen :
    ersetztDurchAnstaltspflege ja ja = ja ∧ ersetztDurchAnstaltspflege nein ja = nein ∧
    geschuldet ja ja nein = ja ∧ geschuldet ja ja ja = nein ∧ geschuldet ja nein nein = nein ∧
    kosmetik ja nein nein = .krankenbehandlung ∧ kosmetik nein ja nein = .freiwillig ∧ kosmetik nein nein nein = .keine ∧
    angehoerigeOhneAnspruch true true = true ∧ angehoerigeOhneAnspruch true false = false ∧
    angehoerigeOhneAnspruch false true = false := by decide

/-! ## § 91: Ärztliche Hilfe -/

/-- § 91 Abs 1 Satz 1: Pflichtleistung für die Dauer der Krankheit ohne zeitliche Grenze, durch niedergelassene Ärzte,
    Gruppenpraxen, Einrichtungen des Trägers oder Vertragseinrichtungen.
    @key p91/abs1/satz1 -/
def aerztlicheHilfe (krankheitDauert erbringerZugelassen : Wertung) : Wertung := und krankheitDauert erbringerZugelassen

/-- Fassung des § 91, die im Modell antwortet. -/
def stichtag91 : Datum := ⟨2025, 1, 1⟩

/-- § 91 Abs 1 Z 1 bis 4: Der ärztlichen Hilfe gleichgestellte Behandlungen, wie in § 135 Abs 1 ASVG. Physio-, Logo-,
    Ergotherapie und Heilmasseur auf ärztliche Verschreibung; Diagnostik auf Verschreibung oder psychotherapeutische
    Zuweisung; klinisch-psychologische Behandlung und Psychotherapie mit ärztlicher Untersuchung vor der zweiten
    Behandlung im Abrechnungszeitraum.
    @key p91/abs1/satz2
    @key p91/abs1/z1/satz1
    @key p91/abs1/z1/lita
    @key p91/abs1/z1/litb
    @key p91/abs1/z1/litc
    @key p91/abs1/z1/s1
    @key p91/abs1/z2/satz1
    @key p91/abs1/z2/lita
    @key p91/abs1/z2/litb
    @key p91/abs1/z2/s1
    @key p91/abs1/z3
    @key p91/abs1/z4 -/
def gleichgestellt (b : ASVG.Krankenbehandlung133.Behandlung) (n : ASVG.Krankenbehandlung133.Nachweise) (tag : Datum) :
    Option Wertung :=
  if tag.lt stichtag91 then some offen else ASVG.Krankenbehandlung133.gleichgestellt b n tag

theorem gsvg_aerztliche_hilfe :
    aerztlicheHilfe ja ja = ja ∧ aerztlicheHilfe ja nein = nein ∧ aerztlicheHilfe nein ja = nein ∧
    gleichgestellt .physiotherapie ⟨true, true, false, 1, false⟩ ⟨2026, 3, 2⟩ = some ja ∧
    gleichgestellt .physiotherapie ⟨true, false, false, 1, false⟩ ⟨2026, 3, 2⟩ = some nein ∧
    gleichgestellt .physiotherapie ⟨true, true, false, 1, false⟩ ⟨2025, 1, 1⟩ = some ja ∧
    gleichgestellt .physiotherapie ⟨true, true, false, 1, false⟩ ⟨2024, 12, 31⟩ = some offen ∧
    gleichgestellt .psychotherapie ⟨true, false, false, 2, false⟩ ⟨2026, 3, 2⟩ = some nein ∧
    gleichgestellt .psychotherapie ⟨true, false, false, 2, true⟩ ⟨2026, 3, 2⟩ = some ja := by decide +kernel

/-! ## § 92: Heilmittel -/

/-- § 92 Abs 1: Arzneien und sonstige Mittel zur Beseitigung oder Linderung der Krankheit oder zur Sicherung des
    Heilerfolges.
    @key p92/abs1/satz1
    @key p92/abs1/lita
    @key p92/abs1/litb -/
def heilmittel (notwendigeArznei sonstigesMittelZumHeilzweck : Wertung) : Wertung :=
  oder notwendigeArznei sonstigesMittelZumHeilzweck

/-- § 92 Abs 3 Satz 1 bis 3 mit § 418 Abs 3: Rezeptgebühr je Heilmittel in Cent. 2026 nicht vervielfacht (7,55 Euro), 2027
    7,90 Euro; ab 2028 noch nicht kundgemacht.
    @key p92/abs3/satz1
    @key p92/abs3/satz2
    @key p92/abs3/satz3 -/
def rezeptgebuehr (jahr : Nat) : Option Nat := ASVG.RezeptgebuehrAufwertung.kundgemacht jahr

/-- § 92 Abs 2 bis 6: Was die versicherte Person für ein Heilmittel an Rezeptgebühr zahlt (Cent). Ein Kostenanteil nach
    § 86 wird nicht eingehoben; liegt der Kassenverkaufspreis unter der Gebühr, wird nicht auf Rechnung der Kasse
    abgegeben. Befreit bei anzeigepflichtiger übertragbarer Krankheit (Abs 4), sozialer Schutzbedürftigkeit nach den
    Richtlinien (Abs 5) und erreichter Obergrenze (Abs 6).
    @key p92/abs2/satz2
    @key p92/abs2/satz3
    @key p92/abs4
    @key p92/abs5
    @key p92/abs6/satz1 -/
def zuZahlen (jahr kassenverkaufspreis : Nat) (aufRezept kasseUebernimmt : Bool) (b : ASVG.Rezeptgebuehr.Befreiung) :
    Option Nat :=
  (rezeptgebuehr jahr).map (fun g => ASVG.Rezeptgebuehr.einzuheben g kassenverkaufspreis aufRezept kasseUebernimmt b)

theorem gsvg_rezeptgebuehr_werte :
    rezeptgebuehr 2025 = some 755 ∧ rezeptgebuehr 2026 = some 755 ∧ rezeptgebuehr 2027 = some 790 ∧
    rezeptgebuehr 2028 = none := by decide

theorem gsvg_heilmittel_nie_mehr_als_gebuehr (j p g : Nat) (r k : Bool) (b : ASVG.Rezeptgebuehr.Befreiung)
    (h : rezeptgebuehr j = some g) : ∀ z, zuZahlen j p r k b = some z → z ≤ g := by
  intro z hz
  simp only [zuZahlen, h, Option.map_some, Option.some.injEq] at hz
  subst hz
  unfold ASVG.Rezeptgebuehr.einzuheben
  split <;> omega

theorem gsvg_rezept_beispiele :
    heilmittel ja nein = ja ∧ heilmittel nein ja = ja ∧ heilmittel nein nein = nein ∧
    zuZahlen 2027 1500 true true {} = some 790 ∧ zuZahlen 2027 790 true true {} = some 790 ∧
    zuZahlen 2027 789 true true {} = some 0 ∧
    zuZahlen 2027 1500 false true {} = some 0 ∧ zuZahlen 2027 1500 true false {} = some 0 ∧
    zuZahlen 2027 1500 true true { uebertragbareKrankheit := true } = some 0 ∧
    zuZahlen 2027 1500 true true { schutzbeduerftig := true } = some 0 ∧
    zuZahlen 2027 1500 true true { obergrenzeErreicht := true } = some 0 ∧
    zuZahlen 2028 1500 true true {} = none := by decide

/-- § 92 Abs 6 mit § 809 Abs 4 ASVG: Ist die Obergrenze der Rezeptgebühren im Jahr erreicht? `netto` ist das jährliche
    Nettoeinkommen ohne Sonderzahlungen, `gezahlt` die Summe der Gebühren (Cent); `none` ohne kundgemachten Satz. -/
def obergrenzeErreicht (jahr netto gezahlt : Nat) : Option Bool :=
  (ASVG.RezeptgebuehrAufwertung.obergrenzeHunderttausendstel jahr).map (fun h => decide (netto * h ≤ gezahlt * 100000))

/-- 2 % von 20.000 Euro sind 400 Euro, 2027 1,875 % sind 375 Euro. -/
theorem gsvg_obergrenze_2026 :
    obergrenzeErreicht 2026 2000000 40000 = some true ∧ obergrenzeErreicht 2026 2000000 39999 = some false ∧
    obergrenzeErreicht 2027 2000000 37500 = some true ∧ obergrenzeErreicht 2027 2000000 37499 = some false ∧
    obergrenzeErreicht 2026 2000001 40000 = some false ∧ obergrenzeErreicht 2025 2000000 40000 = none := by decide

end AustrianLawLean.GSVG.KvBehandlung
