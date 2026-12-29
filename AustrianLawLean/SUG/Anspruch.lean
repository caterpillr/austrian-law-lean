import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Sonderunterstützung: Anspruch, Altersgrenze, Beginn und Ende (§§ 1, 1a, 4, 6, 11, Art. V SUG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Sonderunterstützungsgesetz (SUG), Gesetzesnummer `10008279`, Stand 28. Dezember 2026, CC BY 4.0:
§ 1 (`NOR40124849`, ab 1. Jänner 2011), § 1a (`NOR40235910`, ab 1. Jänner 2023), § 4 (`NOR40108835`, ab 1. Jänner 2010),
§ 6 (`NOR12096596`), § 11 (`NOR40210891`, ab 1. Jänner 2020), Art. V (`NOR40235911`, ab 1. Jänner 2023).
Stammfassung BGBl. Nr. 642/1973.

Zitate:
* § 1 Abs 1: „Anspruch auf Sonderunterstützung nach diesem Bundesgesetz haben Personen, denen das Arbeitsmarktservice
  auch unter weitestmöglichem Einsatz von Förderungsmaßnahmen keine zumutbare Beschäftigung vermitteln kann“ und
  „im Zeitpunkt der Beendigung des Dienstverhältnisses das 52. Lebensjahr vollendet haben“
* § 1a: „Beginnend mit 1. Jänner 2023 ist die Altersgrenze für den Zugang zur Sonderunterstützung gemäß § 1 Abs. 1
  Z 1 jährlich bis 2035 mit 1. Jänner um neun Monate zu erhöhen.“
* § 4 Abs 1: „Die Sonderunterstützung gebührt ab dem Tag der Antragstellung bis zum Anfall einer Pension aus den
  Versicherungsfällen der geminderten Arbeitsfähigkeit“ und „bzw. bis zur Erfüllung der Anspruchsvoraussetzungen für
  eine Pension aus einem der Versicherungsfälle des Alters“
* § 4 Abs 2: „sofern der Anspruch am darauffolgenden Werktag geltend gemacht worden ist.“
* § 6: „auf Antrag der Fortbezug der Sonderunterstützung zu gewähren, sofern nicht die Anspruchsvoraussetzungen für
  die Gewährung einer im § 4 genannten Pension erfüllt sind.“
* § 11: „bis zur Leistungsfeststellung ein Vorschuß gemäß § 368 Abs. 2 ASVG zu gewähren.“
* Art. V Abs 30: „Dieses Bundesgesetz ist nur auf Dienstnehmer anzuwenden, die ihren Anspruch auf
  Sonderunterstützung vor dem 1. Jänner 2036 geltend machen.“

## Geltungsbeginn
Art. V Abs 25 und die Beachte zu § 1: § 1 Abs 1 in der Fassung des Budgetbegleitgesetzes 2011 „gilt ausnahmslos für
Ansprüche auf Sonderunterstützung, die erstmals für Zeitraume nach Ablauf des 31. Dezember 2010 zuerkannt werden“ (so
geschrieben im RIS). **Lesart:** Die Sonderunterstützung gebührt ab dem Antragstag (§ 4 Abs 1), also entscheidet der
Antragstag: vor dem 1. Jänner 2011 antwortet das Modell `offen`. Die Fassung davor (bis Ende 2010) verlangte in Z 1
das 52. Lebensjahr, bei Beendigung bis Ende 1995 das 51. (`NOR40059378`); sie wird nicht gerechnet. Ansprüche nach
Art. IV Abs 3 und Art. V Abs 7 (Übergang 1995/1996) sind nicht modelliert. Vor 2011 antwortet `anspruch` auch dann
`offen`, wenn eine Voraussetzung der geltenden Fassung fehlt: Die früheren Fassungen und diese Übergangsfälle sind nicht
durchgeprüft.

## Lesarten
* **Altersgrenze nach § 1a.** Der Text sagt nicht, ob das Jahr der Beendigung oder das des Antrags zählt. Das Modell
  rechnet beide; gehen sie auseinander, ist das Ergebnis `offen` (`jahr_offen`).
* **Vollendung.** Das Modell nimmt ein Lebensjahr samt den Zusatzmonaten als vollendet am Tag nach Ablauf an
  (VwGH 95/08/0240, Rechtssatz, in `Grundlagen.Lebensalter`). Endet das Dienstverhältnis am Tag davor, fällt sein Ende
  mit der Vollendung zusammen; das bleibt `offen`.
* **Tag der Pension.** Am Tag des Anfalls der Pension und am Tag, an dem die Voraussetzungen der Alterspension erfüllt
  werden, sagt „bis zum“ nicht, ob die Sonderunterstützung noch gebührt: `offen`.

## Rechtsprechung
Abfragen (29. Dezember 2026, Rechtssätze): VwGH „SUG §1“ 1 und „SUG §4“ 13 Treffer (davon gelesen 10): sie betreffen die
Sozialunterstützungsgesetze der Länder, nicht dieses Gesetz. OGH „SUG §1“ 5 Treffer, zur Arbeitslosigkeit von
Gemeinderatsmitgliedern (RS0086758, RS0050693, zur früheren Z 2) und zum Zweck der Leistung (RS0072833). Keine
Entscheidung zur Zählweise des § 1a gefunden. OGH „SUG §4“ und „SUG §13“ je 0 Treffer; zu § 5 siehe `SUG/Leistung`.

## Befunde
* `spaeter_beantragt_offen`: Beispiel, in dem die Grenze nach dem Jahr der Beendigung erreicht ist, nach dem Jahr des
  Antrags nicht: Das Ergebnis ist `offen`.
* `ab_2036_nein`: Wer den Anspruch ab dem 1. Jänner 2036 geltend macht, hat keinen (Art. V Abs 30), auch wenn alles
  andere vorliegt.
* `vorschuss_ohne_wartezeit`: Der Vorschuss des § 11 hängt nicht an der Wartezeit.

## Nicht modelliert
* § 2 (Ruhen), § 5 (Ausmaß), § 7 (Krankenversicherung), § 10 (Kontrollmeldung), § 18 (Einbehalt): in
  `SUG/Leistung`.
* § 11 Satz 2 (Anrechnung des Vorschusses) und die Bedingungen des § 368 Abs 2 ASVG.
* § 3 (kein Bezug von Leistungen der Arbeitslosenversicherung neben der Sonderunterstützung): wirkt auf das AlVG.
* § 8 (Verfahren), § 9 (Mitteilung des AMS), § 12 (Kostenersatz des Bundes), § 13 erster Satz (Verweis auf §§ 7 bis 12,
  21a, 22, 39a, 49 AlVG), § 14 (Verweis auf das ASVG), §§ 15 bis 17 (Gleichstellungen), § 19, § 20.
* Die Wartezeit (§ 1 Abs 1 letzter Satz), die zehn Jahre und 60 Monate (Z 2): Eingaben, nicht berechnet.
* § 1 Abs 2 (Bedachtnahme bei der Zumutbarkeit): Teil der Wertung `keineBeschaeftigungVermittelbar`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 1a, 4, 6, 11 und Art. V SUG | `jahr_offen`, `ab_2036_nein`, `vorschuss_ohne_wartezeit`

namespace AustrianLawLean.SUG.Anspruch

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (plusMonate le lt folgetag wochentag)

/-- Zusätzliche Monate der Altersgrenze (§ 1a): ab 2023 jedes Jahr neun, die letzte Erhöhung am 1. Jänner 2035.
    @key 10008279/p1a -/
def zusatzMonate (j : Nat) : Nat := 9 * (min j 2035 - 2022)

/-- Die Zusatzmonate steigen mit dem Jahr nie ab. -/
theorem zusatz_monoton {j k : Nat} (h : j ≤ k) : zusatzMonate j ≤ zusatzMonate k := by
  unfold zusatzMonate
  simp only [Nat.min_def]
  split <;> split <;> omega

/-- Zwischen 2023 und 2034 kommen jedes Jahr genau neun Monate dazu. -/
theorem zusatz_stufe {j : Nat} (h1 : 2023 ≤ j) (h2 : j ≤ 2034) : zusatzMonate (j + 1) = zusatzMonate j + 9 := by
  unfold zusatzMonate
  simp only [Nat.min_def]
  split <;> split <;> omega

/-- Ab 2035 bleiben es 117 Monate (neun Jahre und neun Monate). -/
theorem zusatz_ab_2035 {j : Nat} (h : 2035 ≤ j) : zusatzMonate j = 117 := by
  unfold zusatzMonate
  simp only [Nat.min_def]
  split <;> omega

example : zusatzMonate 2022 = 0 ∧ zusatzMonate 2023 = 9 ∧ zusatzMonate 2035 = 117 ∧ zusatzMonate 2040 = 117 := by
  decide

/-- Der Tag, ab dem das 52. Lebensjahr und die Zusatzmonate des Jahres `j` erreicht sind. -/
def schwellenTag (geburt : Datum) (j : Nat) : Datum :=
  plusMonate (AustrianLawLean.Grundlagen.Datum.geburtstag geburt 52) (zusatzMonate j)

example : schwellenTag { jahr := 1970, monat := 7, tag := 1 } 2023 = { jahr := 2023, monat := 4, tag := 1 } := by decide
example : schwellenTag { jahr := 1972, monat := 2, tag := 29 } 2023 = { jahr := 2024, monat := 11, tag := 29 } := by
  decide

/-- Ist die Grenze des Jahres `j` bei Beendigung am Tag `ende` erreicht? Am Tag vor dem Schwellentag `offen`
    (Lesarten im Kopf).
    @key 10008279/p1/abs1/z1 -/
def alterErreicht (geburt ende : Datum) (j : Nat) : Wertung :=
  if le (schwellenTag geburt j) ende then ja
  else if folgetag ende = schwellenTag geburt j then offen
  else nein

/-- Die Altersvoraussetzung, gerechnet nach dem Jahr der Beendigung und nach dem Jahr des Antrags; gehen die beiden
    auseinander, `offen`. -/
def alter (geburt ende antrag : Datum) : Wertung :=
  if alterErreicht geburt ende ende.jahr = alterErreicht geburt ende antrag.jahr
  then alterErreicht geburt ende ende.jahr else offen

/-- Geltungsbeginn der geltenden Fassung des § 1 Abs 1 (Art. V Abs 25). -/
def geltungsbeginn2011 : Datum := { jahr := 2011, monat := 1, tag := 1 }

/-- § 4 Abs 1 in der geltenden Fassung gilt für Anfallstage nach dem 31. Dezember 2009 (Art. V Abs 22). -/
def geltungsbeginn2010 : Datum := { jahr := 2010, monat := 1, tag := 1 }

/-- Die Tatsachen zu § 1 Abs 1 SUG. Alle Felder sind Pflichtfelder. -/
structure Fakten where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Tag der Beendigung des Dienstverhältnisses. -/
  beendigung : Datum
  /-- Tag der Antragstellung (§ 4 Abs 1; zugleich Geltendmachung nach Art. V Abs 30). -/
  antragstag : Datum
  /-- Z 2: vor der Arbeitslosigkeit mindestens zehn Jahre in knappschaftlichen Betrieben (§ 15 Abs 2 ASVG), die an ihrem
      Standort eine produktionstechnische Einheit nach § 34 ArbVG bilden. -/
  zehnJahreKnappschaft : Bool
  /-- Z 2: mindestens 60 Monate Arbeiten nach Anlage 9 oder 10 zum ASVG. -/
  sechzigMonate : Bool
  /-- Arbeitsfähig. -/
  arbeitsfaehig : Bool
  /-- Arbeitswillig. -/
  arbeitswillig : Bool
  /-- Arbeitslos. -/
  arbeitslos : Bool
  /-- Wartezeit für eine Leistung aus dem Versicherungsfall des Alters am Stichtag (Monatserster nach der Beendigung)
      erfüllt. -/
  wartezeit : Bool
  /-- Das AMS kann auch mit allen Förderungsmaßnahmen keine zumutbare Beschäftigung vermitteln (Rechtsfrage,
      § 1 Abs 1 und 2). -/
  keineBeschaeftigungVermittelbar : Wertung

/-- Anspruch dem Grunde nach (§ 1 Abs 1). Vor 2011 `offen`, ab dem 1. Jänner 2036 geltend gemacht `nein`, bei
    fehlender fester Voraussetzung `nein`, sonst Alter und Vermittelbarkeit. `ja` sagt nichts über Ruhen (§ 2).
    @key 10008279/p1/abs1
    @nicht-modelliert 10008279/p1/abs2: Bedachtnahmen bei der Zumutbarkeit, Teil der Wertung keineBeschaeftigungVermittelbar
    @nicht-modelliert 10008279/art5: Inkrafttreten und Übergang alter Fälle; gerechnet werden nur Abs 25 (Stichtag) und Abs 30 (Ende 2036) -/
def anspruch (f : Fakten) : Wertung :=
  if lt f.antragstag geltungsbeginn2011 then offen
  else if !lt f.antragstag { jahr := 2036, monat := 1, tag := 1 } then nein
  else if !f.zehnJahreKnappschaft || !f.sechzigMonate || !f.arbeitsfaehig || !f.arbeitswillig || !f.arbeitslos
      || !f.wartezeit then nein
  else Wertung.und (alter f.geburt f.beendigung f.antragstag) f.keineBeschaeftigungVermittelbar

/-- Beispiel: Geburt 2. Juli 1970, Beendigung und Antrag am 2. Jänner 2024 (53 Jahre und 6 Monate). -/
def beispiel : Fakten :=
  { geburt := { jahr := 1970, monat := 7, tag := 2 }, beendigung := { jahr := 2024, monat := 1, tag := 2 },
    antragstag := { jahr := 2024, monat := 1, tag := 2 }, zehnJahreKnappschaft := true, sechzigMonate := true,
    arbeitsfaehig := true, arbeitswillig := true, arbeitslos := true, wartezeit := true,
    keineBeschaeftigungVermittelbar := ja }

example : anspruch beispiel = ja := by decide
example : anspruch { beispiel with keineBeschaeftigungVermittelbar := offen } = offen := by decide
example : anspruch { beispiel with keineBeschaeftigungVermittelbar := nein } = nein := by decide
/-- Ein Tag vor dem Schwellentag: `offen`; zwei Tage davor: `nein`. -/
example : anspruch { beispiel with beendigung := { jahr := 2024, monat := 1, tag := 1 } } = offen := by decide
example : anspruch { beispiel with
    beendigung := { jahr := 2023, monat := 3, tag := 31 }
    antragstag := { jahr := 2023, monat := 4, tag := 5 } } = nein := by decide
/-- Ende 2023, Antrag 2024: Nach dem Beendigungsjahr ist die Grenze erreicht, nach dem Antragsjahr nicht: `offen`. -/
example : anspruch { beispiel with beendigung := { jahr := 2023, monat := 12, tag := 31 } } = offen := by decide
example : anspruch { beispiel with antragstag := { jahr := 2010, monat := 12, tag := 31 } } = offen := by decide
example : anspruch { beispiel with
    antragstag := { jahr := 2035, monat := 12, tag := 31 }
    geburt := { jahr := 1960, monat := 1, tag := 1 } } = ja := by decide
example : anspruch { beispiel with zehnJahreKnappschaft := false } = nein := by decide
example : anspruch { beispiel with sechzigMonate := false } = nein := by decide
example : anspruch { beispiel with arbeitsfaehig := false } = nein := by decide
example : anspruch { beispiel with arbeitswillig := false } = nein := by decide
example : anspruch { beispiel with arbeitslos := false } = nein := by decide
example : anspruch { beispiel with wartezeit := false } = nein := by decide

/-- **Art. V Abs 30.** Ab dem 1. Jänner 2036 geltend gemacht gibt es keinen Anspruch, gleich wie die übrigen
    Tatsachen liegen.
    @key 10008279/art5/abs30 -/
theorem ab_2036_nein (f : Fakten) (h : lt f.antragstag { jahr := 2036, monat := 1, tag := 1 } = false) :
    anspruch f = nein := by
  have h11 : lt f.antragstag geltungsbeginn2011 = false := by
    have hj : 2036 ≤ f.antragstag.jahr := by
      simp [lt] at h
      omega
    have h1 : ¬ f.antragstag.jahr < 2011 := by omega
    have h2 : f.antragstag.jahr ≠ 2011 := by omega
    simp [lt, geltungsbeginn2011, h1, h2]
  simp [anspruch, h, h11]

example : anspruch { beispiel with antragstag := { jahr := 2036, monat := 1, tag := 1 } } = nein := by decide

/-- Gehen die Zählung nach dem Beendigungsjahr und nach dem Antragsjahr auseinander, ist die Altersfrage `offen`. -/
theorem jahr_offen (geburt ende antrag : Datum)
    (h : alterErreicht geburt ende ende.jahr ≠ alterErreicht geburt ende antrag.jahr) :
    alter geburt ende antrag = offen := by
  simp [alter, h]

/-- Beispiel zu `jahr_offen`: Beendigung 2024 an der Grenze, Antrag erst 2025 (dann neun Monate mehr). -/
theorem spaeter_beantragt_offen :
    anspruch { beispiel with antragstag := { jahr := 2025, monat := 1, tag := 2 } } = offen := by decide

/-- § 11: Vorschuss bis zur Leistungsfeststellung für Antragsteller, die alles außer der Wartezeit erfüllen.
    @key 10008279/p11 -/
def vorschuss (f : Fakten) (leistungFestgestellt : Bool) : Wertung :=
  if leistungFestgestellt then nein else anspruch { f with wartezeit := true }

/-- Der Vorschuss hängt nicht an der Wartezeit (ausgewiesen: folgt unmittelbar aus der Definition). -/
theorem vorschuss_ohne_wartezeit (f : Fakten) (b w : Bool) :
    vorschuss { f with wartezeit := w } b = vorschuss f b := rfl

example : vorschuss { beispiel with wartezeit := false } false = ja := by decide
example : vorschuss beispiel true = nein := by decide

/-- Ein Stichtag, mit dem die Leistung endet: am Tag selbst `offen`, davor `ja`, danach `nein`. -/
def vorEnde (tag : Datum) : Option Datum → Wertung
  | none => ja
  | some e => if lt tag e then ja else if tag = e then offen else nein

/-- § 4 Abs 1: Läuft die Leistung am Tag `tag`? `beginnTag` ist der Tag, ab dem sie gebührt (`beginn`, § 4 Abs 2),
    `invaliditaetspension` der Anfall einer Pension wegen geminderter Arbeitsfähigkeit (nicht Knappschaftspension) oder
    dauernder Erwerbsunfähigkeit, `alterspension` der Tag, an dem die Voraussetzungen einer Alterspension (nicht
    Knappschaftssold) erfüllt sind; `none`, wenn nicht eingetreten. Beginnt die Leistung vor 2010, `offen` (§ 4 Abs 1
    gilt in dieser Fassung nach Art. V Abs 22 erst für Anfallstage nach 2009; die Fassung davor ist nicht gerechnet).
    Der Anspruch selbst (§ 1) und das Ruhen (§ 2) sind nicht mitgeprüft.
    @key 10008279/p4/abs1 -/
def laeuftAm (beginnTag : Datum) (invaliditaetspension alterspension : Option Datum) (tag : Datum) : Wertung :=
  if lt tag beginnTag then nein
  else if lt beginnTag geltungsbeginn2010 then offen
  else Wertung.und (vorEnde tag invaliditaetspension) (vorEnde tag alterspension)

private def d (j m t : Nat) : Datum := { jahr := j, monat := m, tag := t }

example : laeuftAm (d 2024 3 1) none none (d 2024 2 29) = nein := by decide
example : laeuftAm (d 2024 3 1) none none (d 2024 3 1) = ja := by decide
example : laeuftAm (d 2024 3 1) none (some (d 2027 5 1)) (d 2027 4 30) = ja := by decide
example : laeuftAm (d 2024 3 1) none (some (d 2027 5 1)) (d 2027 5 1) = offen := by decide
example : laeuftAm (d 2024 3 1) none (some (d 2027 5 1)) (d 2027 5 2) = nein := by decide
example : laeuftAm (d 2024 3 1) (some (d 2025 1 1)) (some (d 2027 5 1)) (d 2025 1 2) = nein := by decide
example : laeuftAm (d 2009 3 1) none none (d 2012 1 1) = offen := by decide
example : laeuftAm (d 2009 12 31) none none (d 2010 4 1) = offen := by decide
example : laeuftAm (d 2010 1 1) none none (d 2010 4 1) = ja := by decide

/-- § 4 Abs 2: Ab welchem Tag die Leistung gebührt, wenn die Voraussetzungen ab `seit` erfüllt sind und am
    `antragstag` geltend gemacht wird. Rückwirkend ab `seit` nur, wenn `seit` ein Samstag, Sonntag oder gesetzlicher
    Feiertag ist, der Anspruch an diesem Tag nicht geruht hat und am darauffolgenden Werktag geltend gemacht wurde
    (ob das der Tag des Antrags ist, sagt die Eingabe). **Lesart:** Ein Antrag vor `seit` wirkt erst ab `seit`, denn
    vorher gebührt nichts (§ 1).
    @key 10008279/p4/abs2 -/
def beginn (seit antragstag : Datum) (feiertag geruht amFolgendenWerktag : Bool) : Datum :=
  if lt antragstag seit then seit
  else if (wochentag seit ≥ 5 || feiertag) && !geruht && amFolgendenWerktag then seit else antragstag

/-- 6. und 7. Jänner 2024 sind Samstag und Sonntag; Antrag am Montag, dem 8. -/
example : beginn (d 2024 1 6) (d 2024 1 8) false false true = d 2024 1 6 := by decide
example : beginn (d 2024 1 6) (d 2024 1 8) false true true = d 2024 1 8 := by decide
example : beginn (d 2024 1 6) (d 2024 1 9) false false false = d 2024 1 9 := by decide
/-- Ein Werktag ohne Feiertag: keine Rückwirkung. -/
example : beginn (d 2024 1 8) (d 2024 1 9) false false true = d 2024 1 9 := by decide
/-- Antrag vor Ende des Dienstverhältnisses: die Leistung gebührt erst ab Erfüllung der Voraussetzungen. -/
example : beginn (d 2024 3 1) (d 2024 2 1) false false false = d 2024 3 1 := by decide
/-- Feiertag an einem Montag (1. Jänner 2024). -/
example : beginn (d 2024 1 1) (d 2024 1 2) true false true = d 2024 1 1 := by decide

/-- Ergebnis des Fortbezugs nach § 6. -/
inductive Fortbezug where
  | zuGewaehren
  | antragNoetig
  | ausgeschlossen
  /-- § 6 regelt nur Personen, die Sonderunterstützung schon bezogen haben. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 6: Fortbezug für Arbeitslose, die die Leistung schon bezogen haben, auf Antrag, sofern nicht die Voraussetzungen
    einer Pension nach § 4 erfüllt sind. Arbeitsfähig und arbeitswillig kommen über § 13 mit § 7 AlVG dazu (Lesart).
    `zuGewaehren` heißt dem Grunde nach; Sperren und Ruhen sind nicht geprüft.
    @key 10008279/p6 -/
def fortbezug (schonBezogen arbeitslos arbeitsfaehig arbeitswillig antrag pensionsVoraussetzungen : Bool) :
    Fortbezug :=
  if !schonBezogen then .nichtGeregelt
  else if !arbeitslos || !arbeitsfaehig || !arbeitswillig || pensionsVoraussetzungen then .ausgeschlossen
  else if antrag then .zuGewaehren else .antragNoetig

example : fortbezug true true true true true false = .zuGewaehren := by decide
example : fortbezug true true true true false false = .antragNoetig := by decide
example : fortbezug true true true true true true = .ausgeschlossen := by decide
example : fortbezug true false true true true false = .ausgeschlossen := by decide
example : fortbezug true true false true true false = .ausgeschlossen := by decide
example : fortbezug true true true false true false = .ausgeschlossen := by decide
example : fortbezug false true true true true false = .nichtGeregelt := by decide

end AustrianLawLean.SUG.Anspruch
