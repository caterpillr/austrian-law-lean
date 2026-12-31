import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Grundversorgungsgesetz (K-GrvG): Zielgruppe, Rechtsanspruch, Einschränkung

Fassung: RIS, Gesetzesnummer 20000199, Dokumentnummer des Gesetzes LKT30000199, geltende Fassung am 28. Dezember 2026
(zuletzt geändert durch LGBl. Nr. 32/2026, Stand laut RIS 28. Mai 2026). CC BY 4.0.

Zitate (wörtlich, Auszüge):
* **§ 2 Abs 1 (LKT40018227):** „die unterstützungswürdig sind und die ihren Hauptwohnsitz in Kärnten haben oder sich in
  Kärnten aufhalten.“
* **§ 2 Abs 3 (LKT40018227), Auszug:** Schutzbedürftig sind a) „Fremde, die einen Asylantrag oder einen Antrag auf
  internationalen Schutz gestellt haben (Asylwerber), über den noch nicht rechtskräftig abgesprochen ist“; b) „Fremde ohne
  Aufenthaltsrecht, über deren Asylantrag oder Antrag auf internationalen Schutz rechtskräftig negativ abgesprochen wurde, die aus
  rechtlichen oder tatsächlichen Gründen nicht abschiebbar sind“; f) „Personen, denen ab 1. Mai 2004 Asyl in Österreich gewährt
  wird (Asylberechtigte), während der ersten vier Monate nach Asylgewährung“.
* **§ 2 Abs 4 (LKT40018227):** „Die Unterstützung für Fremde, die angehalten werden, ruht für die Dauer der behördlichen oder
  gerichtlichen Anhaltung.“
* **§ 2 Abs 5 Z 1 (LKT40018227):** „Fremde erhalten trotz Hauptwohnsitz oder Aufenthalt in Kärnten keine Grundversorgung, wenn sie
  in einer Betreuungseinrichtung des Bundes oder eines anderen Bundeslandes tatsächlich untergebracht sind und dort versorgt
  werden“.
* **§ 2 Abs 5 Z 2 (LKT40018227):** „wenn sie nach Maßgabe der Grundversorgungsvereinbarung einem anderen Bundesland als Kärnten
  zugewiesen wurden oder Grundversorgung in Kärnten beantragen, ohne dass eine Zuweisung durch den Bund nach Maßgabe der
  Grundversorgungsvereinbarung vorgenommen wurde oder sie sich im asylrechtlichen Zulassungsverfahren befinden.“
* **§ 2 Abs 5a (LKT40018227), gekürzt:** Das Land „kann Fremde im Sinne des Abs. 3 lit. a, die sich im asylrechtlichen
  Zulassungsverfahren befinden […], im Falle einer Überlastung der Bundesbetreuungsstellen in Einzelfällen in organisierten
  Unterkünften in die Grundversorgung des Landes aufnehmen.“
* **§ 2 Abs 6 (LKT40018227):** „Die Unterstützung endet jedenfalls mit dem Verlassen des Landesgebietes, soweit Österreich nicht
  durch internationale Normen zur Rücknahme verpflichtet ist.“
* **§ 3 Abs 1 lit a bis c, Auszug (LKT40021037):** Die Grundversorgung umfasst „Unterbringung in geeigneten Unterkünften“,
  „Versorgung mit angemessener Verpflegung“ und „Gewährung eines monatlichen Taschengeldes für Personen in organisierten
  Unterkünften und für unbegleitete minderjährige Fremde, ausgenommen bei individueller Unterbringung gemäß § 6 Abs. 1 lit. b“.
* **§ 3 Abs 3a (LKT40021037):** „Auf eine bestimmte Leistungsform der Grundversorgung, insbesondere eine bestimmte Unterkunft,
  besteht kein Anspruch.“
* **§ 3 Abs 5 und 6 (LKT40021037), gekürzt:** Mitwirkung und Anzeige jeder Änderung; die zu Unrecht empfangenen Leistungen „sind
  vom Leistungsempfänger rückzuerstatten“. Sie „darf ganz oder teilweise nachgesehen werden, wenn die Ziele dieses Gesetzes
  gefährdet würden.“
* **§ 5a Abs 1 (LKT40021038), Eingang:** „Grundversorgungsleistungen gemäß §§ 3 bis 5 sind einzuschränken, einzustellen oder zu
  verweigern, wenn der Fremde“; Z 1: „eine angebotene Leistung ablehnt, eine zugewiesene Unterkunft nicht in Anspruch nimmt oder
  unbegründet oder ohne begründete Abmeldung mehr als drei Tage verlässt“; Z 3: „eine Einschränkung, Einstellung oder Verweigerung
  ist nicht zulässig, wenn das Verfahren zugelassen wird (§ 28 des Asylgesetzes 2005)“; Z 4 bis Z 9 (Mitwirkung,
  Sicherheit und Ordnung, Waffen, Integration, Pflichten nach dem Integrationsgesetz, Arbeitskraft).
* **§ 5a Abs 2 (LKT40021038):** „Durch die Einschränkung, Einstellung oder Verweigerung der Leistungen darf die medizinische
  Notversorgung und die unbedingt erforderliche Behandlung von Krankheiten des Fremden nicht gefährdet werden.“
* **§ 5a Abs 3 und 3a (LKT40021038):** „unter Berücksichtigung der Verhältnismäßigkeit“; „Eine Einschränkung ist nur nach
  vorheriger schriftlicher Ermahnung zulässig.“
* **§ 6 Abs 1 Z 4 (LKT40020541):** „für Taschengeld pro Person und Monat € 40,--“ (Kostenhöchstsatz, inklusive Steuern und Abgaben).
* **§ 9 Abs 2 (LKT40015642):** „Ein Rechtsanspruch auf Leistungen der Grundversorgung besteht nur für Fremde gemäß § 2 Abs. 3
  lit. a.“ Und: ein schriftlicher Bescheid ist „nur zu erlassen, wenn dem Antrag des Betroffenen nicht oder nicht im vollen Umfang
  entsprochen wird oder der Betroffene dies innerhalb von zwei Wochen ab Mitteilung über die Zuerkennung verlangt.“ Über die
  Einschränkung, Einstellung oder Verweigerung nach § 5a Abs 1 „ist jedenfalls mit schriftlichem Bescheid abzusprechen.“
* **§ 9 Abs 3 (LKT40015642):** Über Leistungen an Personen nach § 2 Abs 3 lit. b bis f „entscheidet das Land im Wege der
  Privatwirtschaftsverwaltung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 in der Normsuche der RIS-Judikatur mit ‚GrundversorgungsG Krnt‘: VwGH 19 Treffer (zehn
Rechtssätze gezeigt und gelesen), VfGH 1 (B 1298/09, zur Beschwerdelegitimation der Landesregierung), LVwG 22 (Entscheidungstexte,
nur einzeln und auszugsweise angesehen; der gelesene Auszug betrifft Geldersatz für vorenthaltene Leistungen, nicht modelliert).

* **VwGH Ra 2018/21/0013, 3. Juli 2018:** Der Fremde ist über seine Obliegenheiten zu informieren, erst daran knüpft die
  Einstellung an (zur damaligen Fassung; `massnahmeGeboten` prüft die Information nicht). Die Ausreise nach § 2 Abs 6 ist ein
  eigener Einstellungsgrund ohne Abwägung nach § 5a Abs 3; so liest es auch `anspruch`.
* **VwGH 2011/01/0005, 27. Februar 2013** (Fassung vor LGBl. Nr. 32/2010): Die Unterstützungswürdigkeit fehlt nur bei besonders
  schwerem Fehlverhalten (Wertung `unterstuetzungswuerdig`); lit b und d stellen allein auf die Nichtabschiebbarkeit ab.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 2 Abs 1 gewährt der Zielgruppe Leistungen als Anspruch, § 9 Abs 2 gibt einen Rechtsanspruch „nur für Fremde gemäß § 2
  Abs. 3 lit. a.“ Das Modell trennt `anspruch` (Zielgruppe nach § 2) und `rechtsanspruch` (§ 9 Abs 2).

## Geltungsbeginn

§ 2 gilt in der modellierten Fassung seit 3. Jänner 2024, § 9 seit 1. Jänner 2024, § 5a seit 21. Mai 2026; vorher `offen`. Die
früheren Fassungen sind nicht verglichen. Nach Art. II Abs 2 LGBl. Nr. 32/2010 sind bei Inkrafttreten anhängige Verfahren nach dem
alten Recht zu führen; solche Verfahren liegen vor den Stichtagen. Zur Fassung LGBl. Nr. 32/2026: Art. II Abs 2 lässt bis zum erstmaligen Angebot der Integrationserklärung keine fehlende
Bereitschaft annehmen; das ist nicht modelliert und gehört in die Wertung `integrationVerweigert`. Die Grenze „1. Mai 2004“ in § 2 Abs 3 lit f wird nicht geprüft.

## Befunde

* **Nur Asylwerber haben einen Rechtsanspruch (`nur_asylwerber`):** § 9 Abs 2, während `anspruch` die Zielgruppen des § 2 meint; über die anderen Gruppen wird privatwirtschaftlich
  entschieden (Abs 3).
* **Ausschluss geht vor (`ausschluss_geht_vor`, bewiesen für die Unterbringung):** Versorgung beim Bund oder in einem anderen Land und Zuweisung in ein anderes Land
  schließen aus.
* **Zulassungsverfahren:** Ausschluss, außer das Land nimmt einen Asylwerber im Einzelfall auf (§ 2 Abs 5a); bei anderen Gruppen
  hilft die Aufnahme nicht.
* **Ausreise (`ausreise_ohne_ruecknahme_endet`, `ausreise_mit_ruecknahme_offen`):** Die Unterstützung endet mit dem Verlassen des
  Landes, soweit keine Rücknahmepflicht besteht. Besteht sie, sagt der Text nichts: `offen`.
* **Pflicht zur Maßnahme (`notversorgung_schuetzt`):** § 5a Abs 1 sagt „sind … einzuschränken, einzustellen oder zu verweigern“;
  die Notversorgung und die unbedingt erforderliche Behandlung dürfen nicht gefährdet werden (Abs 2).
* **Ermahnung:** Der Grund der Z 7 (Integration) greift im Modell nur nach einer schriftlichen Ermahnung (§ 5a Abs 3a). Dass dies
  auch für Einstellung und Verweigerung gilt, ist eine Lesart.

**Annahmen:** Tatsachen sind Eingaben, Wertungen ohne Voreinstellung; Abwesenheit in ganzen Tagen (Lesart).

## Nicht modelliert

* Die Information über die Obliegenheiten (§ 3 Abs 7) als Voraussetzung der Einstellung.
* Umfang, Mitwirkung, Rückerstattung (§ 3), unbegleitete Minderjährige und besondere Bedürfnisse (§§ 4, 4a), Höchstsätze (§ 6).
* Die Ausnahme der organisatorisch nötigen Verlegung (§ 5a Abs 4), Rechtsberatung (§ 9 Abs 6).
* Die Verschiebung der zweiwöchigen Frist des § 9 Abs 2 (Eingabe `verlangtInFrist`).
* §§ 5, 5b, 7, 8, 10, 11, 12 (Massenflucht, Organisation, Kosten, Datenschutz, Verweise).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 1 bis 6, § 5a Abs 1 bis 3a, § 9 Abs 2 und 3 K-GrvG | `nur_asylwerber`, `ausschluss_geht_vor`, `ausreise_mit_ruecknahme_offen`, `ohne_ermahnung_kein_integrationsgrund`, `notversorgung_schuetzt`

namespace AustrianLawLean.KGrvG.Gesetz

open Grundlagen.Wertung Grundlagen.Wertung.Wertung
open Grundlagen

/-- Schutzgruppe nach § 2 Abs 3 lit a bis f (Tatsachen). `keiner` steht für keine der Gruppen. -/
inductive Kategorie where
  /-- lit a: Asylwerber, Verfahren nicht rechtskräftig abgeschlossen. -/
  | asylwerber
  /-- lit b: ohne Aufenthaltsrecht, rechtskräftig negativ abgeschlossen, nicht abschiebbar. -/
  | negativNichtAbschiebbar
  /-- lit c: Aufenthaltsrecht nach § 8, § 57 Abs 1 Z 1 oder 2 AsylG 2005 oder Verordnung nach § 62 (auch Ukraine-Durchreise). -/
  | aufenthaltsrecht
  /-- lit d: ohne Aufenthaltsrecht, nicht abschiebbar. -/
  | nichtAbschiebbar
  /-- lit e: wiederauflebende vorläufige Aufenthaltsberechtigung. -/
  | wiederaufgelebt
  /-- lit f: Asylberechtigte, `monate` vollendete Monate nach Asylgewährung (Lesart: vollendete Monate). -/
  | asylberechtigt (monate : Nat)
  /-- Keine der Gruppen. -/
  | keiner
  deriving DecidableEq, Repr

/-- Steht die Gruppe aus den Tatsachen fest? (§ 2 Abs 3; Asylberechtigte nur in den ersten vier vollendeten Monaten.) -/
def schutzFeststehend : Kategorie → Bool
  | .asylwerber => true
  | .negativNichtAbschiebbar => true
  | .aufenthaltsrecht => true
  | .nichtAbschiebbar => true
  | .wiederaufgelebt => true
  | .asylberechtigt monate => decide (monate < 4)
  | .keiner => false

/-- Die Tatsachen und Wertungen eines Falls. Jedes Feld ist Pflicht; es gibt keine stille Voreinstellung. -/
structure Fall where
  /-- § 2 Abs 3: Schutzgruppe. -/
  schutz : Kategorie
  /-- § 2 Abs 1: Hauptwohnsitz oder Aufenthalt in Kärnten. -/
  wohnsitzKaernten : Bool
  /-- § 2 Abs 1: unterstützungswürdig (Wertung). -/
  unterstuetzungswuerdig : Wertung
  /-- § 2 Abs 2: hilfsbedürftig (Wertung). -/
  hilfsbeduerftig : Wertung
  /-- § 2 Abs 4: angehalten. -/
  angehalten : Bool
  /-- § 2 Abs 6: Landesgebiet verlassen. -/
  ausgereist : Bool
  /-- § 2 Abs 6: Österreich ist durch internationale Normen zur Rücknahme verpflichtet. -/
  rueckuebernahmepflicht : Bool
  /-- § 2 Abs 5 Z 1: in einer Betreuungseinrichtung des Bundes oder eines anderen Landes tatsächlich untergebracht und dort versorgt. -/
  betreuungAnders : Bool
  /-- § 2 Abs 5 Z 2: einem anderen Bundesland zugewiesen. -/
  zugewiesenAnders : Bool
  /-- § 2 Abs 5 Z 2, zweiter Teil: ohne Zuweisung in Kärnten beantragt. -/
  ohneZuweisung : Bool
  /-- § 2 Abs 5 Z 2: im asylrechtlichen Zulassungsverfahren. -/
  zulassungsverfahren : Bool
  /-- § 2 Abs 5a: Aufnahme durch das Land aus dem Zulassungsverfahren (Ermessen, Wertung). -/
  aufnahme : Wertung

/-- § 2 Abs 5 Z 1 und 2: Ausschluss aus den Tatsachen. -/
def ausschlussFeststeht (f : Fall) : Bool :=
  f.betreuungAnders || f.zugewiesenAnders || (f.ohneZuweisung && !f.zulassungsverfahren)

/-- § 2 Abs 5 Z 2 (Zulassungsverfahren) mit § 2 Abs 5a: ein Ausschluss, außer das Land nimmt einen Asylwerber (lit a) im
    Einzelfall auf. Abs 5a gilt nur für lit a; die Voraussetzungen der Aufnahme (Zuständigkeitsverfahren, Überlastung der
    Bundesbetreuung, Einvernehmen mit dem Bund, Kapazität) stecken in der Wertung `aufnahme`. -/
def zulassungAusschluss (f : Fall) : Wertung :=
  und (ofBool f.zulassungsverfahren) (nicht (und (ofBool (decide (f.schutz = .asylwerber))) f.aufnahme))

/-- § 2 (LKT40018227) gilt seit 3. Jänner 2024. -/
def stand2 : Datum := ⟨2024, 1, 3⟩

/-- § 5a (LKT40021038) gilt seit 21. Mai 2026. -/
def stand5a : Datum := ⟨2026, 5, 21⟩

/-- § 9 (LKT40015642) gilt seit 1. Jänner 2024. -/
def stand9 : Datum := ⟨2024, 1, 1⟩

/-- Ein Tag im geltenden Stand, für die Beispiele. -/
def heute : Datum := ⟨2026, 12, 28⟩

/-- § 2 Abs 1 bis 6: Anspruch auf Grundversorgung nach den Zielgruppen (den Rechtsanspruch des § 9 Abs 2 prüft `rechtsanspruch`). Ein feststehender Ausschluss,
    das Ruhen, eine Ausreise ohne Rücknahmepflicht oder eine fehlende Schutzgruppe ergibt `nein`. Eine Ausreise mit
    Rücknahmepflicht sagt der Text nicht; das ergibt `offen`, soweit nicht eine andere Voraussetzung feststehend fehlt. Fehlt im
    Zulassungsverfahren die Zuweisung, ist offen, ob die Aufnahme nach Abs 5a auch diesen Ausschluss verdrängt. -/
def anspruch (stichtag : Datum) (f : Fall) : Wertung :=
  if Datum.lt stichtag stand2 then offen
  else if ausschlussFeststeht f || f.angehalten || (f.ausgereist && !f.rueckuebernahmepflicht)
      || !f.wohnsitzKaernten || !schutzFeststehend f.schutz then nein
  else
    let voraussetzungen := und f.unterstuetzungswuerdig (und f.hilfsbeduerftig (nicht (zulassungAusschluss f)))
    -- Ob Abs 5a auch den Ausschluss „ohne Zuweisung beantragt“ verdrängt, sagt der Text nicht.
    let mitZuweisung := if f.ohneZuweisung then und offen voraussetzungen else voraussetzungen
    if f.ausgereist then und offen mitZuweisung else mitZuweisung

/-- § 9 Abs 2 erster Satz („nur für … lit. a“): Der Rechtsanspruch ist die notwendige Bedingung, die Gruppe muss lit a sein. -/
def rechtsanspruchMoeglich : Kategorie → Bool
  | .asylwerber => true
  | _ => false

/-- Rechtsanspruch: Nur für lit a kann es ihn geben. Für die übrigen Gruppen entscheidet das Land nach § 9 Abs 3 im Wege der
    Privatwirtschaftsverwaltung; der Rechtsanspruch ist dort `nein`. -/
def rechtsanspruch (stichtag : Datum) (f : Fall) : Wertung :=
  if Datum.lt stichtag stand2 then offen
  else if rechtsanspruchMoeglich f.schutz then anspruch stichtag f else nein

/-- **Satz (nur Asylwerber):** Gehört die Person nicht zu lit a, besteht seit `stand2` kein Rechtsanspruch. -/
theorem nur_asylwerber (stichtag : Datum) (ht : Datum.lt stichtag stand2 = false) (f : Fall)
    (h : rechtsanspruchMoeglich f.schutz = false) : rechtsanspruch stichtag f = nein := by
  simp [rechtsanspruch, ht, h]

/-- **Satz (Ausschluss geht vor):** Bei einer Unterbringung in einer Betreuungseinrichtung des Bundes oder eines anderen Landes
    gibt es keinen Anspruch, auch wenn alle übrigen Merkmale stimmen. -/
theorem ausschluss_geht_vor (stichtag : Datum) (ht : Datum.lt stichtag stand2 = false) (f : Fall) (h : f.betreuungAnders = true) :
    anspruch stichtag f = nein := by
  simp [anspruch, ausschlussFeststeht, ht, h]

/-- **Satz (Ausreise ohne Rücknahmepflicht):** Verlässt die Person das Landesgebiet und ist Österreich nicht zur Rücknahme
    verpflichtet, endet die Unterstützung (§ 2 Abs 6). -/
theorem ausreise_ohne_ruecknahme_endet (stichtag : Datum) (ht : Datum.lt stichtag stand2 = false) (f : Fall)
    (h1 : f.ausgereist = true) (h2 : f.rueckuebernahmepflicht = false) : anspruch stichtag f = nein := by
  simp [anspruch, ht, h1, h2]

/-- **Satz (Ausreise mit Rücknahmepflicht):** Ist Österreich zur Rücknahme verpflichtet, ordnet § 2 Abs 6 das Ende nicht an; das
    Modell gibt `offen`. -/
theorem ausreise_mit_ruecknahme_offen (stichtag : Datum) (ht : Datum.lt stichtag stand2 = false) (f : Fall) (h1 : f.ausgereist = true)
    (h2 : f.rueckuebernahmepflicht = true) (h3 : ausschlussFeststeht f = false) (h4 : f.angehalten = false)
    (h5 : f.wohnsitzKaernten = true) (h6 : schutzFeststehend f.schutz = true) (h7 : f.unterstuetzungswuerdig = ja)
    (h8 : f.hilfsbeduerftig = ja) (h9 : f.zulassungsverfahren = false) (h10 : f.ohneZuweisung = false) :
    anspruch stichtag f = offen := by
  simp [anspruch, zulassungAusschluss, ht, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, ofBool, und, nicht]

/-- Beispiel: Asylwerber mit Wohnsitz in Kärnten, unterstützungswürdig und hilfsbedürftig: Anspruch steht zu. -/
def beispielAsylwerber : Fall :=
  { schutz := .asylwerber, wohnsitzKaernten := true, unterstuetzungswuerdig := ja, hilfsbeduerftig := ja,
    angehalten := false, ausgereist := false, rueckuebernahmepflicht := false, betreuungAnders := false,
    zugewiesenAnders := false, ohneZuweisung := false, zulassungsverfahren := false, aufnahme := offen }

example : rechtsanspruch heute beispielAsylwerber = ja := by decide
example : rechtsanspruch heute { beispielAsylwerber with schutz := .aufenthaltsrecht } = nein := by decide
example : anspruch heute { beispielAsylwerber with betreuungAnders := true } = nein := by decide
example : anspruch heute { beispielAsylwerber with ausgereist := true, rueckuebernahmepflicht := true } = offen := by decide
example : anspruch ⟨2024, 1, 2⟩ beispielAsylwerber = offen ∧ anspruch ⟨2024, 1, 3⟩ beispielAsylwerber = ja := by decide

/-- Beispiel Zulassungsverfahren: ohne Aufnahme `nein`, mit Aufnahme `ja`, offene Aufnahme `offen`; außerhalb von lit a hilft die
    Aufnahme nicht. -/
example : anspruch heute { beispielAsylwerber with zulassungsverfahren := true, aufnahme := nein } = nein := by decide
example : anspruch heute { beispielAsylwerber with zulassungsverfahren := true, aufnahme := ja } = ja := by decide
example : anspruch heute { beispielAsylwerber with zulassungsverfahren := true, aufnahme := offen } = offen := by decide
example : anspruch heute { beispielAsylwerber with schutz := .nichtAbschiebbar, zulassungsverfahren := true, aufnahme := ja }
    = nein := by decide

/-- § 5a Abs 1 und 3: Verhalten und Verhältnismäßigkeit. Jede Auslösung ist eine Tatsache oder eine Wertung, ohne Voreinstellung. -/
structure Verhalten where
  /-- § 5a Abs 1 Z 1 (erster Teil): eine angebotene Leistung abgelehnt, eine zugewiesene Unterkunft nicht genutzt. -/
  leistungAbgelehnt : Bool
  /-- § 5a Abs 1 Z 1 (zweiter Teil): unbegründet oder ohne begründete Abmeldung mehr als drei Tage verlassen (Tage). -/
  abwesendTage : Nat
  /-- § 5a Abs 1 Z 2: Asylantrag nicht unmittelbar nach Eintritt gestellt. -/
  spaetAntrag : Bool
  /-- § 5a Abs 1 Z 3: weiterer Asylantrag innerhalb von sechs Monaten nach rechtskräftigem Abschluss. -/
  weitererAntrag : Bool
  /-- § 5a Abs 1 Z 3, Ausnahme: das Verfahren wird zugelassen (§ 28 AsylG 2005). -/
  verfahrenZugelassen : Bool
  /-- § 5a Abs 1 Z 4: Mitwirkung trotz Aufforderung nicht erbracht. -/
  mitwirkungVerweigert : Bool
  /-- § 5a Abs 1 Z 5: Sicherheit und Ordnung fortgesetzt und nachhaltig gefährdet (Wertung). -/
  sicherheitGefaehrdet : Wertung
  /-- § 5a Abs 1 Z 6: Waffen oder Munition entgegen dem Waffengesetz. -/
  waffen : Bool
  /-- § 5a Abs 1 Z 7: beharrlich nicht zur Teilnahme an integrationsfördernden Maßnahmen bereit (Wertung). Nach Art. II Abs 2
      LGBl. Nr. 32/2026 darf das bis zum erstmaligen Angebot der Integrationserklärung nicht angenommen werden (dann `nein`
      eingeben). -/
  integrationVerweigert : Wertung
  /-- § 5a Abs 1 Z 8: schuldhaft Pflichten nach § 6 Abs 1 oder § 16c Abs 1 Integrationsgesetz verletzt (Wertung). -/
  pflichtSchuldhaft : Wertung
  /-- § 5a Abs 1 Z 9: nicht zum zumutbaren Einsatz der Arbeitskraft bereit (Wertung). -/
  arbeitskraftVerweigert : Wertung
  /-- § 5a Abs 3: Verhältnismäßigkeit im Einzelfall (Wertung). -/
  verhaeltnismaessig : Wertung
  /-- § 5a Abs 2: Die geplante Maßnahme würde die medizinische Notversorgung oder die unbedingt erforderliche Behandlung von
      Krankheiten gefährden. -/
  notversorgungGefaehrdet : Bool
  /-- § 5a Abs 3a: schriftliche Ermahnung erfolgt. -/
  ermahnt : Bool

/-- § 5a Abs 1: Die einzelnen Auslöser. Z 3 wirkt nur ohne Zulassung, Z 7 nur nach einer Ermahnung (§ 5a Abs 3a). -/
def ausloeser (v : Verhalten) : Wertung :=
  let z1 := oder (ofBool v.leistungAbgelehnt) (ofBool (decide (v.abwesendTage > 3)))
  let z2 := ofBool v.spaetAntrag
  let z3 := und (ofBool v.weitererAntrag) (nicht (ofBool v.verfahrenZugelassen))
  let z4 := ofBool v.mitwirkungVerweigert
  let z5 := v.sicherheitGefaehrdet
  let z6 := ofBool v.waffen
  let z7 := und (ofBool v.ermahnt) v.integrationVerweigert
  let z8 := v.pflichtSchuldhaft
  let z9 := v.arbeitskraftVerweigert
  [z1, z2, z3, z4, z5, z6, z7, z8, z9].foldl oder nein

/-- § 5a Abs 1 bis 3: Die Maßnahme ist geboten (Pflicht „sind … einzuschränken, einzustellen oder zu verweigern“), wenn ein
    Auslöser vorliegt, die Maßnahme verhältnismäßig ist und die Notversorgung nicht gefährdet wird. -/
def massnahmeGeboten (stichtag : Datum) (v : Verhalten) : Wertung :=
  if Datum.lt stichtag stand5a then offen
  else und (ausloeser v) (und v.verhaeltnismaessig (ofBool (!v.notversorgungGefaehrdet)))

/-- Beispiel ohne Auffälligkeit. -/
def beispielRuhig : Verhalten :=
  { leistungAbgelehnt := false, abwesendTage := 0, spaetAntrag := false, weitererAntrag := false,
    verfahrenZugelassen := false, mitwirkungVerweigert := false, sicherheitGefaehrdet := nein, waffen := false,
    integrationVerweigert := nein, pflichtSchuldhaft := nein, arbeitskraftVerweigert := nein,
    verhaeltnismaessig := ja, notversorgungGefaehrdet := false, ermahnt := false }

/-- **Satz (Drei Tage):** Die Abwesenheit wirkt als Auslöser erst ab dem vierten Tag. -/
theorem drei_tage_kein_ausloeser : ausloeser { beispielRuhig with abwesendTage := 3 } = nein ∧
    ausloeser { beispielRuhig with abwesendTage := 4 } = ja := by
  decide

/-- **Satz (Ohne Ermahnung kein Integrationsgrund):** Ohne vorherige Ermahnung trägt die Verweigerung der Integration nichts. -/
theorem ohne_ermahnung_kein_integrationsgrund :
    ausloeser { beispielRuhig with integrationVerweigert := ja } = nein ∧
    ausloeser { beispielRuhig with integrationVerweigert := ja, ermahnt := true } = ja := by
  decide

/-- **Satz (Notversorgung schützt):** Würde die geplante Maßnahme die medizinische Notversorgung oder die unbedingt erforderliche Behandlung
    gefährden, ist diese Maßnahme nicht geboten (eine mildere, die beides wahrt, ist damit nicht beurteilt), auch wenn ein Auslöser vorliegt (§ 5a Abs 2). -/
theorem notversorgung_schuetzt (stichtag : Datum) (ht : Datum.lt stichtag stand5a = false) (v : Verhalten)
    (h : v.notversorgungGefaehrdet = true) : massnahmeGeboten stichtag v = nein := by
  have h' : ofBool (!v.notversorgungGefaehrdet) = nein := by simp [ofBool, h]
  unfold massnahmeGeboten
  rw [h', ht]
  cases ausloeser v <;> cases v.verhaeltnismaessig <;> rfl

/-- Beispiel: Vier Tage Abwesenheit lösen die Maßnahme aus, wenn sie verhältnismäßig ist; vor dem 21. Mai 2026 offen. -/
example : massnahmeGeboten heute { beispielRuhig with abwesendTage := 4 } = ja := by decide
example : massnahmeGeboten heute { beispielRuhig with abwesendTage := 4, verhaeltnismaessig := nein } = nein := by decide
example : massnahmeGeboten heute { beispielRuhig with abwesendTage := 4, verhaeltnismaessig := offen } = offen := by decide
example : massnahmeGeboten ⟨2026, 5, 20⟩ { beispielRuhig with abwesendTage := 4 } = offen := by decide

/-- § 9 Abs 2 zweiter und dritter Satz: Ist ein schriftlicher Bescheid zu erlassen? Die Sätze gelten für die Leistungen mit
    Rechtsanspruch (lit a): bei Einschränkung, Einstellung oder Verweigerung nach § 5a Abs 1 jedenfalls, bei der Gewährung nur,
    wenn dem Antrag nicht in vollem Umfang entsprochen wird oder der Betroffene den Bescheid binnen zwei Wochen ab Mitteilung
    verlangt (`verlangtInFrist`, die Verschiebung eines Fristendes ist nicht gerechnet). Für die übrigen Gruppen entscheidet das
    Land privatwirtschaftlich (Abs 3): `nein`. -/
def bescheidNoetig (stichtag : Datum) (schutz : Kategorie) (einschraenkung volleStattgabe verlangtInFrist : Bool) : Wertung :=
  if Datum.lt stichtag stand9 then offen
  else ofBool (rechtsanspruchMoeglich schutz && (einschraenkung || !volleStattgabe || verlangtInFrist))

/-- Beispiel: Volle Stattgabe ohne Verlangen kein Bescheid, Einschränkung immer, für lit c nie. -/
example : bescheidNoetig heute .asylwerber false true false = nein ∧ bescheidNoetig heute .asylwerber true true false = ja ∧
    bescheidNoetig heute .aufenthaltsrecht true true false = nein ∧
    bescheidNoetig ⟨2023, 12, 31⟩ .asylwerber true true false = offen := by decide

end AustrianLawLean.KGrvG.Gesetz
