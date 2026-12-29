import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Sozialhilfegesetz 1998: Vereinbarungen, meldepflichtige Pflege- und Betreuungseinrichtungen, innovative Projekte,
Strafen (§§ 60 Abs 4, 64a, 64b, 64e, 64f, 65, 67 Abs 5 Oö. SHG)

Fassung: RIS, Landesrecht Oberösterreich, CC BY 4.0, abgerufen am 28. Dezember 2026. Gesetzesnummer `10000617`. § 60 `LOO12009193` (ab
1. Jänner 1999), §§ 64a bis 64f `LOO40021457`, `LOO40021458`, `LOO40021459`, `LOO40021460`, `LOO40021461`, `LOO40021462` und § 65 `LOO40021454`
(ab 1. Oktober 2020, LGBl. Nr. 82/2020), § 67 `LOO40025467` (ab 1. Jänner 2025).

Zitate (wörtlich):

* § 60 Abs 4: „Die Kündigung einer Vereinbarung ist jederzeit bei Verletzung der Vereinbarung sowie bei Verletzung von
  arbeits- und sozialversicherungsrechtlichen Vorschriften möglich.“
* § 64a Abs 1: „in denen mindestens drei Erwachsene, pflege- oder betreuungsbedürftige Menschen eine vorübergehende oder dauerhafte
  Wohnmöglichkeit“.
* § 64b Abs 1: „spätestens acht Wochen vor der Betriebsaufnahme schriftlich zu melden.“
* § 64b Abs 2: „spätestens zwölf Wochen vor der Betriebseinstellung schriftlich zu melden.“
* § 64e Abs 2: „Die Behörde kann die Untersagung des Betriebs einer meldepflichtigen Pflege- und Betreuungseinrichtung mittels Bescheid
  verfügen“.
* § 65 Abs 3: „mit einer Geldstrafe bis zu 5.000 Euro, im Wiederholungsfall mit einer Geldstrafe bis zu 10.000 Euro zu bestrafen.“

## Geltungsbeginn

* §§ 64a bis 64f und § 65 in der gerechneten Fassung seit dem 1. Oktober 2020 (LGBl. Nr. 82/2020, Art. IV Abs 1: mit Ablauf des Tages der
  Kundmachung am 30. September 2020); Funktionen, die eine Tat, Meldung oder Untersagung datieren, antworten für frühere Tage mit `none` oder `offen`; die
  Prüfung der Projektvoraussetzungen, die Berichtsfrist und der Strafrahmen `rahmenCent` haben keine Datumssperre.
* **Übergang (Art. IV Abs 3 LGBl. Nr. 82/2020):** Schon bestehende, nicht anerkannte und nicht ausgenommene Einrichtungen hatten die
  Meldung nach § 64b Abs 1 binnen drei Monaten nach dem Inkrafttreten nachzuholen (`meldungBestehendRechtzeitig`).
* § 60 Abs 4: seit 1. Jänner 1999 unverändert.
* § 67 Abs 5 (Fristuntergrenze): gerechnet ab 1. Jänner 2025; die früheren Fassungen sind nicht gelesen (davor `offen`).

## Lesarten

* § 64b ist eine Rückwärtsfrist: An einem freien Tag zwischen dem vorangehenden und dem folgenden Werktag `offen`.
* § 60 Abs 4: ‚Unter Einhaltung einer viermonatigen Kündigungsfrist‘ zum Jahresende heißt Erklärung bis 31. August.
* § 64f Abs 5: Wer nur von einzelnen baulichen oder personellen Standards abweichen will, bekommt keine Bewilligung.

## Rechtsprechung

Abfragen im RIS am 28. Dezember 2026 im Normfeld ‚SHG OÖ 1998‘ bei VwGH und LVwG zu §§ 60, 64a, 64b, 64e, 64f, 65 und 67: keine
Treffer; die Wortsuche ‚Sozialhilfegesetz UND Pflegeeinrichtung UND Meldepflicht‘ ergab ebenfalls keine.

## Befunde

* **Acht Wochen vor dem Start (`meldefristen`):** Wer ab 1. März 2027 betreiben will, muss bis 4. Jänner 2027 melden; vor der Einstellung
  zwölf Wochen.
* **Drei Bewohner genügen (`unter_drei_nicht_meldepflichtig`):** Ab drei pflegebedürftigen Erwachsenen besteht Meldepflicht.
* **Nur der Betrieb ohne Meldung wird bei Wiederholung teurer (`wiederholung_nur_ohne_meldung`).**

## Nicht modelliert

* § 60 Abs 1 bis 3 (Inhalt der Vereinbarung, Entgelt), § 64c (Qualitätsstandards, nur als Straftatbestand), § 64d (Kontrollrechte),
  § 64e Abs 1, 3 Satz 1 und 4 (Mängelauftrag, Sofortmaßnahmen, Aufhebung), § 64f Abs 1 bis 3, 6 und 8 bis 10 (Abs 10 erklärt § 63
  Abs 3 bis 5 für sinngemäß anwendbar; `zuGenehmigen` verlangt das nicht).
* Verjährung und Zusammentreffen von Verwaltungsübertretungen (§§ 22 und 31 VStG) sowie die Strafbemessung.
* Das Oö. Chancengleichheitsgesetz und die Anerkennung nach § 64 Abs 2 (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60 Abs 4, 64a, 64b, 64e, 64f, 65, 67 Abs 5 Oö. SHG 1998 (Kündigung, private Pflegeeinrichtungen, Strafen) | `meldefristen`, `unter_drei_nicht_meldepflichtig`, `wiederholung_nur_ohne_meldung`

namespace AustrianLawLean.OoeSHG.Einrichtungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender Regel rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder)

/-! ## Geltungsbeginn -/

/-- §§ 64a bis 65: in Kraft seit diesem Tag (LGBl. Nr. 82/2020). -/
def giltAb64 : Datum := ⟨2020, 10, 1⟩

/-! ## Kündigung einer Vereinbarung mit Leistungserbringern (§ 60 Abs 4) -/

/-- § 60 Abs 4: Kündigung am `tag`, wirksam am `zum`. Bei Verletzung der Vereinbarung oder arbeits- und sozialversicherungsrechtlicher
    Vorschriften jederzeit. Sonst, wenn die Vereinbarung nichts Weiteres bestimmt (`eigeneRegel = false`), zum Jahresende mit
    viermonatiger Frist: zum 31. Dezember, Zugang der Erklärung (`tag`) bis 31. August; ist der 31. August ein freier Tag, ist der folgende
    Werktag `offen` (**Lesart**). Mit eigener Regel: `none` (die Regel der Vereinbarung). Vor 1999 `none`.
    @key p60/abs4
    @nicht-modelliert p60/abs1: Vereinbarungen müssen Zielen und Grundsätzen entsprechen (Wertung ohne Rechtsfolge im Absatz).
    @nicht-modelliert p60/abs2: Mindestinhalte der Vereinbarung (Liste ohne Rechtsfolge im Absatz).
    @nicht-modelliert p60/abs3: kostendeckendes Entgelt und Verordnungsermächtigung. -/
def kuendigungWirksam (verletzung eigeneRegel : Bool) (tag zum : Datum) : Option Wertung :=
  if Datum.lt tag ⟨1999, 1, 1⟩ then none
  else if verletzung then some (Wertung.ofBool (Datum.le tag zum))
  else if eigeneRegel then none
  else if decide (zum.monat = 12 ∧ zum.tag = 31) then
    some (rechtzeitigMitOderOhneVerschiebung ⟨zum.jahr, 8, 31⟩ tag)
  else some .nein

/-- **Vier Monate zum Jahresende:** bis 31. August, ab 1. September nur mehr zum Ende des folgenden Jahres. -/
theorem vier_monate_zum_jahresende :
    kuendigungWirksam false false ⟨2026, 8, 31⟩ ⟨2026, 12, 31⟩ = some .ja ∧
      kuendigungWirksam false false ⟨2026, 9, 1⟩ ⟨2026, 12, 31⟩ = some .nein ∧
      kuendigungWirksam false false ⟨2026, 9, 1⟩ ⟨2027, 12, 31⟩ = some .ja ∧
      kuendigungWirksam false false ⟨2026, 3, 1⟩ ⟨2026, 6, 30⟩ = some .nein ∧
      kuendigungWirksam true false ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some .ja ∧
      kuendigungWirksam false true ⟨2026, 3, 1⟩ ⟨2026, 6, 30⟩ = none ∧
      kuendigungWirksam false false ⟨2025, 9, 1⟩ ⟨2025, 12, 31⟩ = some .offen ∧
      kuendigungWirksam false false ⟨2025, 9, 2⟩ ⟨2025, 12, 31⟩ = some .nein := by decide +kernel

/-! ## Meldepflichtige Einrichtungen (§ 64a Abs 1) -/

/-- Die Merkmale des § 64a Abs 1. `pflegebeduerftige` zählt die erwachsenen pflege- oder betreuungsbedürftigen Menschen mit
    Wohnmöglichkeit. -/
structure Einrichtung where
  nachChG : Bool
  anerkanntOderAusgenommen : Bool
  pflegebeduerftige : Nat
  /-- Betreuungs-, Pflege- oder Pflegegeld-Leistungen im Sinn der in Abs 1 genannten Gesetze. -/
  leistungen : Bool

/-- § 64a Abs 1: meldepflichtige Pflege- und Betreuungseinrichtung am `tag`; vor dem 1. Oktober 2020 `none`.
    @key p64a/abs1
    @nicht-modelliert p64a/abs2: Bundesrecht bleibt unberührt. -/
def meldepflichtig (e : Einrichtung) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb64 then none
  else some (!e.nachChG && !e.anerkanntOderAusgenommen && decide (3 ≤ e.pflegebeduerftige) && e.leistungen)

/-- **Ab drei:** Mit weniger als drei pflegebedürftigen Erwachsenen besteht keine Meldepflicht. -/
theorem unter_drei_nicht_meldepflichtig (e : Einrichtung) (tag : Datum) (h : e.pflegebeduerftige < 3)
    (ht : Datum.lt tag giltAb64 = false) : meldepflichtig e tag = some false := by
  have : decide (3 ≤ e.pflegebeduerftige) = false := by simpa using h
  simp [meldepflichtig, this, ht]

example : meldepflichtig ⟨false, false, 2, true⟩ ⟨2026, 1, 1⟩ = some false :=
  unter_drei_nicht_meldepflichtig _ _ (by decide) (by decide)

example : meldepflichtig ⟨false, false, 3, true⟩ ⟨2026, 1, 1⟩ = some true ∧
    meldepflichtig ⟨true, false, 3, true⟩ ⟨2026, 1, 1⟩ = some false ∧ meldepflichtig ⟨false, true, 3, true⟩ ⟨2026, 1, 1⟩ = some false ∧
    meldepflichtig ⟨false, false, 3, false⟩ ⟨2026, 1, 1⟩ = some false ∧
    meldepflichtig ⟨false, false, 3, true⟩ ⟨2020, 9, 30⟩ = none := by decide

/-! ## Meldefristen (§ 64b) -/

/-- Was gemeldet wird. -/
inductive Meldung where
  /-- Abs 1: beabsichtigte Aufnahme des Betriebs, spätestens acht Wochen vorher. -/
  | aufnahme
  /-- Abs 2: beabsichtigte Einstellung, spätestens zwölf Wochen vorher. -/
  | einstellung
deriving DecidableEq

/-- Die Vorlaufzeit in Tagen. -/
def vorlaufTage : Meldung → Nat
  | .aufnahme => 56
  | .einstellung => 84

/-- § 64b: Ist die Meldung am `tag` rechtzeitig für den Termin `termin`? Eine Rückwärtsfrist: Ist der rechnerische letzte Tag ein
    freier Tag, ordnet das Gesetz weder eine Verschiebung an noch schließt es sie aus; zwischen dem vorangehenden und dem folgenden
    Werktag ist `offen` (*Lesart*). `none` für Termine vor dem 1. Oktober 2020. Lag der letzte Meldetag vor dem Inkrafttreten, ist
    die Antwort `offen`.
    @key p64b/abs1
    @key p64b/abs2 -/
def meldungRechtzeitig (m : Meldung) (termin tag : Datum) : Option Wertung :=
  if Datum.lt termin giltAb64 then none
  else if termin.toTag < giltAb64.toTag + vorlaufTage m then some .offen
  else
    let letzter := termin.toTag - vorlaufTage m
    let frei := fun t => Regel.avg33.frei (argKalender .offen) true t
    let e := Grundlagen.Fristende.Ende.aus
      (Grundlagen.Fristende.rueckVerschiebeP frei 10 letzter) (Regel.avg33.verschiebe (argKalender .offen) true letzter)
    some (e.rechtzeitig tag.toTag)

/-- **Acht und zwölf Wochen:** Betrieb ab 1. März 2027 (Montag): Meldung am 4. Jänner rechtzeitig, am 5. nicht. Einstellung zum
    1. Juni 2027: bis 9. März. -/
theorem meldefristen :
    meldungRechtzeitig .aufnahme ⟨2027, 3, 1⟩ ⟨2027, 1, 4⟩ = some .ja ∧
      meldungRechtzeitig .aufnahme ⟨2027, 3, 1⟩ ⟨2027, 1, 5⟩ = some .nein ∧
      meldungRechtzeitig .einstellung ⟨2027, 6, 1⟩ ⟨2027, 3, 9⟩ = some .ja ∧
      meldungRechtzeitig .einstellung ⟨2027, 6, 1⟩ ⟨2027, 3, 10⟩ = some .nein := by decide +kernel

/-- LGBl. Nr. 82/2020 Art. IV Abs 3: Eine schon am 30. September 2020 bestehende, meldepflichtige Einrichtung hatte die Meldung binnen
    drei Monaten nach dem Inkrafttreten nachzuholen (nach § 33 AVG und Art 5 EuFrÜb; stimmen sie nicht überein: `offen`). -/
def meldungBestehendRechtzeitig (tag : Datum) : Wertung :=
  Grundlagen.Fristende.rechtzeitigAvgOderArt5 (giltAb64.plusMonate 3) tag

/-- **Drei Monate für Bestehende:** bis 4. Jänner 2021 (der 1. Jänner ist ein Feiertag) rechtzeitig, am 5. nicht. -/
theorem bestehende_drei_monate :
    meldungBestehendRechtzeitig ⟨2021, 1, 4⟩ = .ja ∧ meldungBestehendRechtzeitig ⟨2021, 1, 5⟩ = .nein := by decide +kernel

/-! ## Untersagung (§ 64e) -/

/-- § 64e Abs 2: Die Behörde **kann** untersagen, wenn einer der drei Gründe vorliegt. `true` heißt: Sie darf, nicht: Sie muss. Vor dem
    1. Oktober 2020 `none`.
    @key p64e/abs2
    @nicht-modelliert p64e/abs1: Auftrag zur Mängelbehebung mit angemessener Frist (Tatsache „Auftrag nicht befolgt“ ist Eingabe).
    @nicht-modelliert p64e/abs3/satz1: Sofortmaßnahmen bei ernstlicher Gefährdung.
    @nicht-modelliert p64e/abs4: Aufhebung der Untersagung bei Wegfall des Grundes. -/
def darfUntersagen (ohneMeldung auftragNichtFristgemaess zutrittVerweigert : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb64 then none else some (ohneMeldung || auftragNichtFristgemaess || zutrittVerweigert)

/-- **Nach Abs 2 braucht die Untersagung einen der drei Gründe** (Abs 3 bei ernstlicher Gefährdung ist nicht
    modelliert). Ausgewiesen (entfaltet
    `darfUntersagen`). -/
theorem abs2_ohne_grund : darfUntersagen false false false ⟨2026, 1, 1⟩ = some false := by rfl

example : darfUntersagen true false false ⟨2026, 1, 1⟩ = some true ∧ darfUntersagen false true false ⟨2026, 1, 1⟩ = some true ∧
    darfUntersagen false false true ⟨2026, 1, 1⟩ = some true ∧ darfUntersagen true false false ⟨2020, 9, 30⟩ = none := by decide

/-- § 64e Abs 3 Satz 2: Bescheid innerhalb von vier Wochen nach den Sofortmaßnahmen (Höchstfrist der Behörde; ob ein freier letzter
    Tag verschiebt, ist offen).
    @key p64e/abs3/satz2 -/
def bescheidInFrist (massnahmen bescheid : Datum) : Wertung :=
  if Datum.lt massnahmen giltAb64 then .offen else
  rechtzeitigMitOderOhneVerschiebung (massnahmen.plusTage 28) bescheid

example : bescheidInFrist ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .ja ∧ bescheidInFrist ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = .nein := by
  decide +kernel

/-! ## Innovative Projekte (§ 64f) -/

/-- § 64f Abs 4 Z 1 bis 6, je eine Wertung; `nurStandardabweichung`: Der Antrag will nur von einzelnen baulichen oder personellen
    Standards abweichen (Abs 5). -/
structure Projekt where
  gleichwertigeLeistung : Wertung
  bedarf : Wertung
  wirtschaftlichUndEntgelt : Wertung
  erfahrungFehlt : Wertung
  zeitplan : Wertung
  finanzierung : Wertung
  nurStandardabweichung : Bool

/-- § 64f Abs 4 und 5: Ist das Projekt zu genehmigen?
    @key p64f/abs4
    @key p64f/abs5
    @nicht-modelliert p64f/abs1: Heime als innovative Projekte mit Bewilligung auf Antrag.
    @nicht-modelliert p64f/abs2: Beilagen des Antrags.
    @nicht-modelliert p64f/abs3: Sachverständige.
    @nicht-modelliert p64f/abs6: Anzeige von Beginn, Ende und Betriebsaufnahme an die Landesregierung.
    @nicht-modelliert p64f/abs8: Folgen des Erfahrungsberichts, abhängig von Wertungen zur Zielerreichung.
    @nicht-modelliert p64f/abs9: Geltung für Umbauten.
    @nicht-modelliert p64f/abs10: sinngemäße Anwendung von § 63 Abs 3 bis 5 und § 64. -/
def zuGenehmigen (p : Projekt) : Wertung :=
  if p.nurStandardabweichung then .nein
  else und p.gleichwertigeLeistung (und p.bedarf (und p.wirtschaftlichUndEntgelt (und p.erfahrungFehlt
    (und p.zeitplan p.finanzierung))))

/-- Beispiel: alle Voraussetzungen erfüllt. -/
def musterProjekt : Projekt := ⟨.ja, .ja, .ja, .ja, .ja, .ja, false⟩

/-- **Bloße Abweichung von Standards wird nicht genehmigt,** auch wenn alles andere erfüllt ist (Abs 5). -/
theorem nur_abweichung_nie (p : Projekt) (h : p.nurStandardabweichung = true) : zuGenehmigen p = .nein := by
  simp [zuGenehmigen, h]

example : zuGenehmigen { musterProjekt with nurStandardabweichung := true } = .nein := nur_abweichung_nie _ rfl

example : zuGenehmigen musterProjekt = .ja ∧ zuGenehmigen { musterProjekt with erfahrungFehlt := .nein } = .nein ∧
    zuGenehmigen { musterProjekt with bedarf := .nein } = .nein ∧ zuGenehmigen { musterProjekt with zeitplan := .offen } = .offen ∧
    zuGenehmigen { musterProjekt with gleichwertigeLeistung := .nein } = .nein ∧
    zuGenehmigen { musterProjekt with wirtschaftlichUndEntgelt := .nein } = .nein ∧
    zuGenehmigen { musterProjekt with finanzierung := .nein } = .nein := by decide

/-- § 64f Abs 7: rechnerischer letzter Tag des Erfahrungsberichts, fünf Jahre nach der Bewilligung (auf Verlangen früher). Ob sich ein
    freier Tag verschiebt (der 4. Mai 2031 ist ein Sonntag), rechnet die Funktion nicht; das ist offen.
    @key p64f/abs7 -/
def berichtSpaetestens (bewilligung : Datum) : Datum := bewilligung.plusJahre 5

example : berichtSpaetestens ⟨2024, 2, 29⟩ = ⟨2029, 2, 28⟩ ∧ berichtSpaetestens ⟨2026, 5, 4⟩ = ⟨2031, 5, 4⟩ := by
  decide +kernel

/-! ## Strafen (§ 65) -/

/-- Die Tatbestände des § 65 Abs 1.
    @key p65/abs1 -/
inductive Tat where
  /-- Z 1: Auskunftspflicht nach § 67 Abs 5 oder 6 nicht oder nicht rechtzeitig. -/
  | auskunft
  /-- Z 2: meldepflichtige Einrichtung ohne Meldung betrieben. -/
  | ohneMeldung
  /-- Z 3: Mindestqualitätsstandards (§ 64c) nicht erfüllt. -/
  | standards
  /-- Z 4: Zutritts-, Auskunfts- oder Überprüfungsrechte (§ 64d Abs 2) verweigert oder erschwert. -/
  | kontrolle
deriving DecidableEq

/-- § 65 Abs 2 bis 4: Höchstbetrag der Geldstrafe in Cent in der Fassung ab 2020. Die Wiederholung erhöht nur den Rahmen der Z 2.
    @key p65/abs2
    @key p65/abs3
    @key p65/abs4 -/
def rahmenCent : Tat → Bool → Nat
  | .auskunft, _ => 22000
  | .ohneMeldung, false => 500000
  | .ohneMeldung, true => 1000000
  | .standards, _ => 250000
  | .kontrolle, _ => 250000

/-- Der Rahmen für eine am `tattag` begangene Tat; vor dem 1. Oktober 2020 `none`. -/
def hoechststrafeCent (t : Tat) (wiederholung : Bool) (tattag : Datum) : Option Nat :=
  if Datum.lt tattag giltAb64 then none else some (rahmenCent t wiederholung)

/-- **Nur der Betrieb ohne Meldung wird im Wiederholungsfall teurer.** -/
theorem wiederholung_nur_ohne_meldung (t : Tat) : rahmenCent t false < rahmenCent t true ↔ t = .ohneMeldung := by
  cases t <;> decide

example : hoechststrafeCent .auskunft false ⟨2026, 1, 1⟩ = some 22000 ∧ hoechststrafeCent .ohneMeldung true ⟨2026, 1, 1⟩ = some 1000000 ∧
    hoechststrafeCent .standards true ⟨2026, 1, 1⟩ = some 250000 ∧ hoechststrafeCent .kontrolle false ⟨2026, 1, 1⟩ = some 250000 ∧
    hoechststrafeCent .kontrolle false ⟨2020, 9, 30⟩ = none := by decide

/-- `zugang` ist der Tag, an dem das Ersuchen zugegangen ist (**Lesart**: vorher läuft keine Frist). § 67 Abs 5 und 6: Die im Ersuchen gesetzte Frist muss angemessen sein und mindestens eine Woche betragen. Eine Woche oder länger
    ist nur notwendig: Ob die Frist angemessen ist, ist die Wertung `angemessen`.
    @key p67/abs5/satz1
    @key p67/abs6/satz1
    @nicht-modelliert p67/abs1: Auskünfte von Gerichten, Bundesämtern und AMS.
    @nicht-modelliert p67/abs2: Auskünfte der Finanzämter.
    @nicht-modelliert p67/abs3: Meldeauskünfte der Bürgermeister.
    @nicht-modelliert p67/abs4: Auskünfte der Sozialversicherungsträger.
    @nicht-modelliert p67/abs5/satz2-4: Inhalt des Ersuchens an den Arbeitgeber.
    @nicht-modelliert p67/abs6/satz2-3: Änderungsvermerk.
    @nicht-modelliert p67/abs7: Mitwirkung der Gemeinden.
    @nicht-modelliert p67/abs8: Information der Senioren.
    @nicht-modelliert p67/abs8a: Datenverarbeitung.
    @nicht-modelliert p67/abs9: gemeinsame Verantwortlichkeit für Daten.
    @nicht-modelliert p67/abs10: datenschutzrechtliche Pflichten.
    @nicht-modelliert p67/abs11: Auftragsverarbeiterin ist die Landesregierung.
    @nicht-modelliert p67/abs12: Datensicherheit. -/
def fristGenuegt (zugang ende : Datum) (angemessen : Wertung) : Wertung :=
  if Datum.lt zugang ⟨2025, 1, 1⟩ then .offen
  else if ende.toTag < zugang.toTag + 7 then .nein else angemessen

example : fristGenuegt ⟨2026, 3, 2⟩ ⟨2026, 3, 8⟩ .ja = .nein ∧ fristGenuegt ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ .ja = .ja ∧
    fristGenuegt ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ .offen = .offen ∧ fristGenuegt ⟨2024, 12, 31⟩ ⟨2025, 1, 30⟩ .ja = .offen := by
  decide +kernel

end AustrianLawLean.OoeSHG.Einrichtungen
