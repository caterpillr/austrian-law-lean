import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Jagdgesetz 1993: Jahresjagdkarte, Verweigerung und Jagdgastkarte (§§ 41, 42, 43, 44, 46, 48)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 14. Dezember 2026 (Abruf über `ris.py`). Dokumentnummern:
§ 41 (`LSB40015761`), § 42 (`LSB40016910`), § 43 (`LSB40016911`), § 44 (`LSB40030149`), § 46 (`LSB40016914`), § 48 (`LSB40004069`); § 1 Tilgungsgesetz 1972 (`NOR40270719`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 41 Abs 2:** „Jagdkarten werden ausgestellt: a) als Jahresjagdkarten mit Geltung für ein Jagdjahr, unabhängig vom
  Zeitpunkt ihrer Ausstellung; b) als Jagdgastkarten mit Geltung für einen bestimmten Kalendertag zur Teilnahme an
  Niederwildtreibjagden oder für die Dauer von zwei Wochen.“
* **§ 42 Abs 2:** „Der Landesjägermeister darf die Jahresjagdkarte nur ausstellen, wenn 1. der Bewerber das 16. Lebensjahr
  vollendet hat und die jagdliche Eignung besitzt, 2. kein Verweigerungsgrund nach § 44 vorliegt, 3. eine allenfalls
  erforderliche Ausnahmebewilligung gemäß § 11 Abs 2 Waffengesetz vorliegt und 4. der Erlag des Jahresbeitrages an die
  Salzburger Jägerschaft (§ 124 Abs 3) nachgewiesen wird.“
* **§ 42 Abs 4:** „Vor Vollendung des 18. Lebensjahres dürfen die Besitzer von Jahresjagdkarten die Jagd nur in Begleitung
  eines volljährigen Jagdausübungsberechtigten, der im Besitz einer gültigen Jagdkarte ist, ausüben.“
* **§ 43 Abs 1:** „Bei der erstmaligen Bewerbung um eine Jahresjagdkarte hat der Bewerber den Nachweis der jagdlichen
  Eignung durch das Zeugnis über die erfolgreiche Ablegung der Jagdprüfung (§§ 49 ff.) zu erbringen.“ (Abs 2 bis 4 mit
  Ersatzprüfungen sind nicht modelliert.)
* **§ 44 Abs 1 Z 1:** Verweigerung bei Personen, „die wegen einer vorsätzlichen, mit mindestens einjähriger Freiheitsstrafe bedrohten Handlung oder wegen Vergehens nach § 137 des Strafgesetzbuches (Eingriff in ein fremdes Jagd- oder Fischereirecht)
  gerichtlich verurteilt worden sind, wenn die Strafe nicht getilgt ist oder die Verurteilung nicht der beschränkten Auskunft aus dem Strafregister unterliegt“.
* **§ 44 Abs 1 Z 2:** „bei welchen Tatsachen vorliegen, die die Annahme rechtfertigen, daß sie durch Verwendung von
  Jagdwaffen oder auf andere Weise die öffentliche Sicherheit gefährden werden“.
* **§ 44 Abs 1 Z 5:** verweigert „die auf Grund eines Erkenntnisses des Ehrengerichtes der Salzburger Jägerschaft aus dieser
  ausgeschlossen wurden oder gegen die in einem anderen Bundesland eine gleichartige Maßnahme verhängt wurde, auf die
  Dauer des Ausschlusses.“
* **§ 44 Abs 1 Z 3:** „[…] auf die Dauer von drei Jahren ab Rechtskraft der (letzten) Bestrafung“ (wegen Übertretung
  jagdrechtlicher, naturschutz- oder tierschutzrechtlicher Vorschriften, bei Verstoß gegen die Weidgerechtigkeit oder
  wiederholt). Z 3a (Nachtzielhilfen, fünf Jahre) ist in derselben Eingabe mitgemeint.
* **§ 44 Abs 1 Z 4:** „die nach ihrem sonstigen bisherigen Verhalten keine Gewähr für eine den gesetzlichen Vorschriften
  entsprechende Ausübung der Jagd bieten, auf die Dauer von fünf Jahren nach Beendung des vorgehaltenen Verhaltens“.
* **§ 48 Abs 1:** „Jagdgastkarten können vom Jagdinhaber mit Geltung für seine Jagdgebiete nur an Personen ausgestellt
  werden, die das 18. Lebensjahr bereits vollendet haben, wenn es sich nicht um Lehrlinge eines anerkannten
  Jagdbetriebes oder Schüler von Försterschulen handelt.“
* **§ 48 Abs 3 Satz 1:** „Jagdgastkarten dürfen längstens zwei Wochen vor dem Beginn ihrer Geltung und unter der
  Voraussetzung, daß kein Verweigerungsgrund gemäß § 44 vorliegt, nur an Personen ausgestellt werden, die eine gültige
  Jahresjagdkarte eines österreichischen Bundeslandes besitzen.“

* **§ 46 Abs 1:** Entziehung, „wenn 1. beim Besitzer ein Verweigerungsgrund gemäß § 44 vorliegt; 2. dem Besitzer eine waffenrechtliche Urkunde gemäß § 25 des Waffengesetzes 1996 entzogen worden ist; oder 3. gegen den Besitzer ein Waffenverbot gemäß § 12 des Waffengesetzes 1996 ausgesprochen worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 beim VwGH (Normen `JagdG Slbg 1993 §44` und `§48`, Suchworte ‚Jagdkarte Salzburg‘); zu § 48 kein Treffer
zur Norm. Die Trefferlisten sind nicht vollständig ausgewertet. Gelesen:

* VwGH 3. 2. 2021, Ra 2020/03/0128 (ECLI:AT:VWGH:2021:RA2020030128.L01) und VwGH 18. 6. 2024, Ra 2023/03/0081
  (ECLI:AT:VWGH:2024:RA2023030081.L01), beide zu § 44 Abs 1 Z 4: Für die Prognose ist das bisherige Verhalten heranzuziehen; nach
  Ra 2023/03/0081 kann auch ein einmaliger schwerer Verstoß sie rechtfertigen. Das Modell gibt Z 4 als `Wertung` vor und entscheidet
  sie nicht.
* Ebenfalls gelesen: VwGH 3. 2. 2021, Ra 2020/03/0128 (ECLI:AT:VWGH:2021:RA2020030128.L03), zu § 44 Abs 1 Z 3: Die Entziehung setzt eine Bestrafung voraus
  (im Modell ist Z 3 die Tatsache der Bestrafung). VwGH 21. 1. 1987, 86/03/0171 (zur früheren Rechtslage; § 42 Abs 2 Z 4 sagt heute Entsprechendes): Die Jahresjagdkarte setzt den vorher erfolgten
  Erlag des Jahresbeitrages voraus (§ 42 Abs 2 Z 4, Tatsache im Modell). VwGH 6. 11. 1997, 96/20/0405, zum Waffenverbot (nicht modelliert).
  Zu 99/03/0407 und 96/03/0371 führt das RIS keinen Rechtssatz (»Kein RS.«); die Volltexte sind nicht gelesen.

Zur Verbindung ‚oder‘ in § 44 Abs 1 Z 1 ist keine Entscheidung gelesen; die Lesarten bleiben offen.

## Befunde

* **Unter 16 keine Jahresjagdkarte (`unter_sechzehn_nein`):** Auch mit Prüfung, Beitrag und ohne jeden
  Verweigerungsgrund scheidet eine Karte vor Vollendung des 16. Lebensjahres aus; mit 16 ist die Altersgrenze erfüllt
  (`grenze_sechzehn`).
* **Feststehender Verweigerungsgrund schlägt offene Wertung (`feststehend_verurteilt_nein`):** Liegt eine nicht getilgte, nicht beschränkt beauskunftete Verurteilung
  nach Z 1 fest, ist die Karte `nein`, für jede Wertung der Z 2 und Z 4 (`feststehend_schlaegt_offen` als Beispiel).
  Die Wertung der Z 2 und Z 4 bleibt dann ohne Einfluss.
* **Ehrengericht schließt aus (`ehrengericht_nein`):** Ein Ausschluss aus der Jägerschaft nach Z 5 verweigert die Karte
  für die Dauer des Ausschlusses, unabhängig von allen Wertungen.
* **Offene Gefahrenprognose bleibt offen (`offen_bei_offener_gefahr`):** Entscheidet niemand die Gefahr nach Z 2,
  und fehlt sonst nichts, bleibt auch die Karte offen (am Beispiel); das Modell nimmt keine Gefahr an.
* **Gastkarte erst mit 18 außer für Lehrlinge und Försterschüler (`gast_17_nein`, `gast_18_ja`,
  `gast_lehrling_17_ja`):** Die Altersgrenze des § 48 Abs 1 ist höher als die der Jahresjagdkarte (16). Die
  Ausnahme betrifft nur das Alter, nicht die Voraussetzung der österreichischen Jahresjagdkarte.
* **Zwei Geltungsarten:** Eine Jagdgastkarte gilt einen Kalendertag oder zwei Wochen, also höchstens
  14 Tage; das Modell kennt keine dritte Dauer.

* **Tilgung und beschränkte Auskunft (`verurteilung_oder_und`):** Der Wortlaut des § 44 Abs 1 Z 1 verweigert, „wenn die Strafe nicht getilgt ist oder die Verurteilung nicht der beschränkten Auskunft aus dem Strafregister unterliegt“. Eine getilgte Verurteilung sperrt nicht (§ 1 Abs 2, 4 und 5
  Tilgungsgesetz 1972). `offen` ist nur die nicht getilgte, beschränkt beauskunftete Verurteilung: Wörtlich („oder“) genügt, dass nicht getilgt ist; in der Lesart „und“ wird dann nicht verweigert.
* **Sperrfristen und Entzug (`sperrfristen_grenzen`, `entziehung_waffenverbot`):** Die Sperren der Z 3 und 3a laufen drei bzw. fünf Jahre ab Rechtskraft, Z 4 reicht fünf Jahre nach Ende des Verhaltens. Ein Waffenverbot verweigert die Ausstellung nach § 44 nicht ausdrücklich, führt aber nach § 46 Abs 1 Z 3 zum Entzug.

**Annahmen:** Die Tatsachen (Alter, Eignung, Beitrag, Strafregister, Gastkarte) sind Eingaben, also Pflichtfelder ohne
Voreinstellung. Die Wertungen nach § 44 Abs 1 Z 2 und Z 4 sind als `Wertung` vorgegeben (`ja`, `nein` oder `offen`).
Die Bestrafung der Z 3 (Weidgerechtigkeit) ist eine Tatsache; ob ihr Zeitraum läuft, rechnen `sperreZ3`, `sperreZ3a` und `zeitraumZ4`, deren Ergebnis der Aufrufer in die Eingaben übernimmt.
**Geltung:** § 44 gilt in dieser Fassung seit 1. Jänner 2026 (§§ 41, 42, 43, 46 und 48 seit früher); für Sachverhalte davor ist keine Aussage gemeint, die Zeitraumrechnungen antworten `offen`.

## Nicht modelliert

* § 42 Abs 3 (Übersetzung der Nachweise), § 43 Abs 2 bis 5 (Ersatzprüfungen, Eignungsprüfungen anderer Länder), § 45
  (Verlängerung), § 46 Abs 2 bis § 46b (Verfahren der Entziehung).
* § 48 Abs 1 ab Satz 2 (Geltung im Jagdjahr, Weiterverwendung von Gastkarten), § 48 Abs 2 (Unkostenbeitrag, Haftpflicht),
  Abs 4 bis 6.
* Die Vorlaufzeit „längstens zwei Wochen vor dem Beginn ihrer Geltung“ nach § 48 Abs 3 Satz 1; das Modell kennt keinen Ausstellungszeitpunkt.
* § 44 Abs 2 (Gründe einer Verweigerung oder Entziehung in einem anderen Bundesland sind bei Z 3 und 4 mitzuprüfen): stellt der Aufrufer bei den Tatsachen fest.
* **Ungeklärt:** § 48 Abs 3 Satz 2 spricht vom Nachweis der jagdlichen Eignung „bei ausländischen Jagdgästen“ durch sonstige Jagdkarten oder Zeugnisse. Ob er die österreichische Jahresjagdkarte nach Satz 1 ersetzt, lässt das Modell offen (`gast_auslaender_offen`).
* Übergangsrecht: Beim Inkrafttreten des Jagdgesetzes 1993 bereits ausgestellte Jagdkarten und abgelegte Jagdprüfungen gelten weiter (§ 161 Abs 7). § 44 Abs 1 gilt in der Fassung LGBl Nr 129/2025; eine Übergangsregel für ältere Verurteilungen enthält § 161 dazu nicht.
* Waffenrecht (§ 11 Waffengesetz 1996) als eigene Norm: nur die Tatsache der Ausnahmebewilligung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 41, 42, 43, 44, 46, 48 Salzburger Jagdgesetz 1993 | `verurteilung_oder_und`, `feststehend_verurteilt_nein`, `unter_sechzehn_nein`, `gast_auslaender_offen`

namespace AustrianLawLean.SbgJagdG.Jagdkarte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen

/-- Beginn der Geltung des § 44 in der modellierten Fassung (LGBl Nr 129/2025): 1. Jänner 2026. Für Stichtage davor antworten die Zeitraumrechnungen nicht. -/
def giltAb : Datum := ⟨2026, 1, 1⟩

/-- Die Tatsachen über den Bewerber um eine Jahresjagdkarte. Jedes Feld ist Pflicht (keine Voreinstellung). -/
structure Bewerber where
  /-- Vollendete Lebensjahre (§ 42 Abs 2 Z 1, § 42 Abs 4). -/
  lebensjahre : Nat
  /-- Jagdliche Eignung durch das Zeugnis der Jagdprüfung oder einen Ersatz nachgewiesen (§ 42 Abs 2 Z 1, § 43 Abs 1). -/
  eignung : Bool
  /-- Eine Ausnahmebewilligung nach § 11 Abs 2 Waffengesetz ist erforderlich (§ 42 Abs 2 Z 3). -/
  waffenAusnahmeNoetig : Bool
  /-- Die Ausnahmebewilligung liegt vor (§ 42 Abs 2 Z 3); ohne Bedarf ohne Belang. -/
  waffenAusnahmeVorhanden : Bool
  /-- Der Jahresbeitrag an die Salzburger Jägerschaft ist nachgewiesen (§ 42 Abs 2 Z 4). -/
  beitragNachgewiesen : Bool
  /-- Gerichtlich verurteilt wegen einer in § 44 Abs 1 Z 1 genannten Handlung. -/
  verurteiltZ1 : Bool
  /-- Die Strafe ist nicht getilgt (nur bei einer Verurteilung von Belang). -/
  nichtGetilgt : Bool
  /-- Die Verurteilung unterliegt der beschränkten Auskunft aus dem Strafregister (nur bei einer Verurteilung von Belang). -/
  beschraenkteAuskunft : Bool
  /-- Ausgeschlossen durch Erkenntnis des Ehrengerichtes der Salzburger Jägerschaft oder gleichartige Maßnahme in einem
      anderen Bundesland, für die Dauer des Ausschlusses (§ 44 Abs 1 Z 5). -/
  ehrengerichtAusschluss : Bool
  /-- Bestraft wegen einer Jagd-, Naturschutz- oder Tierschutzübertretung innerhalb der Frist des § 44 Abs 1 Z 3 oder 3a. -/
  jagdUebertretungSperre : Bool
  /-- Gefahr für die öffentliche Sicherheit (§ 44 Abs 1 Z 2): eine Wertung, weil die „Annahme“ gerechtfertigt sein muss. -/
  gefahr : Wertung
  /-- Keine Gewähr für gesetzmäßige Jagdausübung (§ 44 Abs 1 Z 4): eine Wertung. -/
  keineGewaehr : Wertung
  deriving Repr

/-- § 44 Abs 1 Z 1: Liegt der Verweigerungsgrund vor? Eine getilgte Verurteilung zählt nicht: Mit der Tilgung erlöschen alle nachteiligen Folgen (§ 1 Abs 2, 4 und 5 Tilgungsgesetz 1972, `NOR40270719`). Nicht getilgt und nicht beschränkt
    beauskunftet: `ja`. Nicht getilgt, aber beschränkt beauskunftet: die Lesarten „oder“ (Wortlaut) und „und“ trennen sich (`offen`). -/
def verurteilungsGrund (verurteilt nichtGetilgt beschraenkt : Bool) : Wertung :=
  if !(verurteilt && nichtGetilgt) then nein else if beschraenkt then offen else ja

/-- Beispiele: Offen ist nur die nicht getilgte, beschränkt beauskunftete Verurteilung; die getilgte sperrt nicht, auch ohne beschränkte Auskunft. -/
theorem verurteilung_oder_und :
    verurteilungsGrund true true true = offen ∧ verurteilungsGrund true false false = nein ∧ verurteilungsGrund true false true = nein ∧
    verurteilungsGrund true true false = ja ∧ verurteilungsGrund false true false = nein := by
  decide

/-- Liegt der `stichtag` in einem Zeitraum von `jahre` Jahren ab `beginn` („auf die Dauer von … Jahren ab“)? **Lesart:** Die Jahre enden mit Ablauf des Tages, der dem Beginn entspricht (§ 902 Abs 2 ABGB, Klemmregel); bloßer Zeitablauf, kein Werktag. -/
def imZeitraum (jahre : Nat) (beginn stichtag : Datum) : Bool := Datum.le beginn stichtag && Datum.le stichtag (Datum.plusJahre beginn jahre)

/-- § 44 Abs 1 Z 3: Läuft die Sperre von drei Jahren ab Rechtskraft der (letzten) Bestrafung? Ergebnis für die Eingabe `jagdUebertretungSperre`; vor dem Geltungsbeginn `offen`. -/
def sperreZ3 (rechtskraft stichtag : Datum) : Wertung :=
  if Datum.lt stichtag giltAb then offen else ofBool (imZeitraum 3 rechtskraft stichtag)

/-- § 44 Abs 1 Z 3a: Fünf Jahre ab Rechtskraft der (letzten) Bestrafung (Nachtzielhilfen); vor dem Geltungsbeginn `offen`. -/
def sperreZ3a (rechtskraft stichtag : Datum) : Wertung :=
  if Datum.lt stichtag giltAb then offen else ofBool (imZeitraum 5 rechtskraft stichtag)

/-- § 44 Abs 1 Z 4: Liegt der Stichtag noch in den fünf Jahren nach Beendung des vorgehaltenen Verhaltens? Danach trägt Z 4 nicht mehr; ob davor keine Gewähr besteht, bleibt die Wertung `keineGewaehr`. -/
def zeitraumZ4 (verhaltensende stichtag : Datum) : Wertung :=
  if Datum.lt stichtag giltAb then offen else ofBool (imZeitraum 5 verhaltensende stichtag)

/-- Beispiele (Grenztage beidseitig): Drei bzw. fünf Jahre enden mit Ablauf des Jahrestags; vor dem 1. Jänner 2026 `offen`. -/
theorem sperrfristen_grenzen :
    sperreZ3 ⟨2023, 5, 15⟩ ⟨2026, 5, 15⟩ = ja ∧ sperreZ3 ⟨2023, 5, 15⟩ ⟨2026, 5, 16⟩ = nein ∧
    sperreZ3a ⟨2021, 5, 15⟩ ⟨2026, 5, 15⟩ = ja ∧ sperreZ3a ⟨2021, 5, 15⟩ ⟨2026, 5, 16⟩ = nein ∧
    zeitraumZ4 ⟨2021, 2, 1⟩ ⟨2026, 2, 1⟩ = ja ∧ zeitraumZ4 ⟨2021, 2, 1⟩ ⟨2026, 2, 2⟩ = nein ∧
    sperreZ3 ⟨2023, 5, 15⟩ ⟨2025, 12, 31⟩ = offen ∧ sperreZ3 ⟨2023, 5, 15⟩ ⟨2026, 1, 1⟩ = ja := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- § 44 Abs 1: Verweigerungsgrund. Die feststehenden Tatsachen (Z 1, Z 3) gehen vor, die Wertungen (Z 2, Z 4) bleiben offen,
    wenn sie niemand entscheidet. -/
def verweigerung (b : Bewerber) : Wertung :=
  oder (ofBool (b.jagdUebertretungSperre || b.ehrengerichtAusschluss))
    (oder (verurteilungsGrund b.verurteiltZ1 b.nichtGetilgt b.beschraenkteAuskunft) (oder b.gefahr b.keineGewaehr))

/-- § 42 Abs 2 Z 1, 3 und 4 (Altersgrenze 16 nach Z 1): die Tatsachen der Ausstellung. -/
def tatsachenErfuellt (b : Bewerber) : Bool :=
  16 ≤ b.lebensjahre && b.eignung && (!b.waffenAusnahmeNoetig || b.waffenAusnahmeVorhanden) && b.beitragNachgewiesen

/-- § 42 Abs 2 („darf die Jahresjagdkarte nur ausstellen, wenn“): Sind die Voraussetzungen erfüllt? `ja` heißt nur, dass keine der genannten Voraussetzungen fehlt, nicht, dass ein Anspruch auf die Karte besteht; `nein`, dass nicht ausgestellt werden darf.
    Feststehende Mängel schlagen die offene Wertung: fehlt eine Tatsache, ist das Ergebnis `nein`. -/
def voraussetzungen42 (b : Bewerber) : Wertung :=
  und (ofBool (tatsachenErfuellt b)) (nicht (verweigerung b))

/-- Die Musterperson für die Beispiele: alle Tatsachen erfüllt, keine Verurteilung, Wertungen entschieden auf `nein`
    (also kein Verweigerungsgrund) bzw. wie angegeben. -/
def beispielBewerber (lebensjahre : Nat) (gefahr keineGewaehr : Wertung) : Bewerber where
  lebensjahre := lebensjahre
  eignung := true
  waffenAusnahmeNoetig := false
  waffenAusnahmeVorhanden := false
  beitragNachgewiesen := true
  verurteiltZ1 := false
  nichtGetilgt := false
  beschraenkteAuskunft := false
  jagdUebertretungSperre := false
  ehrengerichtAusschluss := false
  gefahr := gefahr
  keineGewaehr := keineGewaehr

/-- § 42 Abs 2 Z 1: Unter 16 Jahren scheidet die Karte aus, auch ohne jeden Verweigerungsgrund. -/
theorem unter_sechzehn_nein (b : Bewerber) (h : b.lebensjahre < 16) : voraussetzungen42 b = nein := by
  unfold voraussetzungen42 tatsachenErfuellt
  have h16 : ¬ (16 ≤ b.lebensjahre) := by omega
  simp [h16, ofBool, und]

example := unter_sechzehn_nein (beispielBewerber 15 nein nein) (by decide)

/-- § 42 Abs 2 Z 1 an der Grenze: Mit 15 Jahren nein, mit 16 Jahren ja (alles andere erfüllt, keine Gefahr). -/
theorem grenze_sechzehn :
    voraussetzungen42 (beispielBewerber 15 nein nein) = nein ∧ voraussetzungen42 (beispielBewerber 16 nein nein) = ja := by
  decide

/-- § 44 Abs 1 Z 1: Eine feststehende Verurteilung verweigert die Karte, auch wenn Z 2 offen ist. -/
theorem feststehend_schlaegt_offen :
    voraussetzungen42 { beispielBewerber 30 offen nein with verurteiltZ1 := true, nichtGetilgt := true } = nein := by
  decide

/-- § 44 Abs 1 Z 1: Für jede Wertung der Z 2 und Z 4 sind die Voraussetzungen bei einer nicht getilgten, nicht beschränkt beauskunfteten Verurteilung `nein` (beide Lesarten einig). -/
theorem feststehend_verurteilt_nein (b : Bewerber) (h : b.verurteiltZ1 = true) (ht : b.nichtGetilgt = true) (hb : b.beschraenkteAuskunft = false) :
    voraussetzungen42 b = nein := by
  have hv : verweigerung b = ja := by
    unfold verweigerung
    simp only [h, ht, hb, verurteilungsGrund]
    cases b.jagdUebertretungSperre <;> cases b.ehrengerichtAusschluss <;> cases b.gefahr <;> cases b.keineGewaehr <;> decide
  unfold voraussetzungen42
  rw [hv]
  cases tatsachenErfuellt b <;> rfl

example := feststehend_verurteilt_nein { beispielBewerber 30 nein nein with verurteiltZ1 := true, nichtGetilgt := true } rfl rfl rfl

/-- § 44 Abs 1 Z 5: Ein Ausschluss durch das Ehrengericht verweigert die Karte, unabhängig von den Wertungen. -/
theorem ehrengericht_nein (b : Bewerber) (h : b.ehrengerichtAusschluss = true) :
    voraussetzungen42 b = nein := by
  have hv : verweigerung b = ja := by
    unfold verweigerung
    simp [h, ofBool, oder]
  unfold voraussetzungen42
  rw [hv]
  cases tatsachenErfuellt b <;> rfl

example := ehrengericht_nein { beispielBewerber 30 nein nein with ehrengerichtAusschluss := true } rfl

/-- Eine offene Gefahrenprognose (§ 44 Abs 1 Z 2) lässt die Karte offen. -/
theorem offen_bei_offener_gefahr : voraussetzungen42 (beispielBewerber 30 offen nein) = offen := by
  decide

/-- Eine feststehende Tatsache schlägt eine offene Wertung auch beim Beitrag: ohne Nachweis `nein`. -/
theorem beitrag_fehlt_nein :
    voraussetzungen42 { beispielBewerber 30 offen offen with beitragNachgewiesen := false } = nein := by
  decide

/-- § 46 Abs 1: Ist die Jahresjagdkarte zu entziehen? Wenn ein Verweigerungsgrund nach § 44 vorliegt (Z 1), eine waffenrechtliche Urkunde nach § 25 Waffengesetz entzogen wurde (Z 2) oder ein Waffenverbot nach § 12 Waffengesetz
    ausgesprochen wurde (Z 3). Die Z 2 und 3 stehen nicht in § 42: Sind sie erfüllt, ist eine sonst ausstellbare Karte sofort wieder zu entziehen. -/
def entziehungGeboten (b : Bewerber) (urkundeEntzogen waffenverbot : Bool) : Wertung :=
  oder (verweigerung b) (ofBool (urkundeEntzogen || waffenverbot))

/-- Beispiel: Eine Person ohne Verweigerungsgrund erfüllt die Voraussetzungen der Ausstellung; bei bestehendem Waffenverbot oder entzogener Urkunde ist die Karte dennoch zu entziehen, ohne beides nicht, bei offener Gefahr offen. -/
theorem entziehung_waffenverbot :
    voraussetzungen42 (beispielBewerber 30 nein nein) = ja ∧ entziehungGeboten (beispielBewerber 30 nein nein) false true = ja ∧
    entziehungGeboten (beispielBewerber 30 nein nein) true false = ja ∧ entziehungGeboten (beispielBewerber 30 nein nein) false false = nein ∧
    entziehungGeboten (beispielBewerber 30 offen nein) false false = offen := by
  decide

/-- § 42 Abs 4: Unter 18 Jahren gilt die Begleitpflicht; ab 18 nicht mehr. -/
def begleitpflicht (b : Bewerber) : Bool := b.lebensjahre < 18

theorem begleitpflicht_grenze : begleitpflicht (beispielBewerber 17 nein nein) = true ∧
    begleitpflicht (beispielBewerber 18 nein nein) = false := by
  decide

/-! ## Jagdgastkarte (§ 41 Abs 2 lit b, § 48) -/

/-- § 41 Abs 2 lit b: Geltung für einen Kalendertag oder für zwei Wochen. -/
inductive Geltung where
  /-- Ein bestimmter Kalendertag, zur Teilnahme an Niederwildtreibjagden. -/
  | kalendertag
  /-- Die Dauer von zwei Wochen. -/
  | zweiWochen
  deriving DecidableEq, Repr

/-- Anzahl der Tage der Geltung (ein Kalendertag oder vierzehn Tage). -/
def Geltung.tage : Geltung → Nat
  | .kalendertag => 1
  | .zweiWochen => 14

/-- Die Tatsachen über den Gast (§ 48 Abs 1 und 3). Jedes Feld ist Pflicht. -/
structure Gast where
  /-- Vollendete Lebensjahre. -/
  lebensjahre : Nat
  /-- Lehrling eines anerkannten Jagdbetriebes oder Schüler einer Försterschule (§ 48 Abs 1 Satz 1). -/
  lehrlingOderFoerstersch : Bool
  /-- Gültige Jahresjagdkarte eines österreichischen Bundeslandes (§ 48 Abs 3 Satz 1). -/
  jahreskarteOesterreich : Bool
  /-- Ausländischer Jagdgast, der die jagdliche Eignung durch sonstige Jagdkarten oder Zeugnisse nachweist (§ 48 Abs 3 Satz 2). -/
  auslaenderMitNachweis : Bool
  deriving Repr

/-- § 48 Abs 1 und 3 („nur an Personen ausgestellt werden“): Sind Alter und Jagdkarte erfüllt und liegt kein Verweigerungsgrund vor (`ja`), oder darf nicht ausgestellt werden (`nein`)? Ob ein ausländischer Gast mit sonstigem Eignungsnachweis (Abs 3 Satz 2) auch ohne österreichische
    Jahresjagdkarte genügt, ist `offen`: Der Satz regelt den Nachweis der Eignung, nicht ob er die Jahresjagdkarte ersetzt. -/
def gastkarte (g : Gast) (verweigert : Wertung) : Wertung :=
  und (ofBool (18 ≤ g.lebensjahre || g.lehrlingOderFoerstersch))
    (und (if g.jahreskarteOesterreich then ja else if g.auslaenderMitNachweis then offen else nein) (nicht verweigert))

/-- § 48 Abs 1: Unter 18 nur für Lehrlinge und Försterschüler; sonst scheidet die Gastkarte aus, für jede Verweigerung. -/
theorem gast_unter_18_ohne_ausnahme (g : Gast) (v : Wertung) (h : g.lebensjahre < 18)
    (hl : g.lehrlingOderFoerstersch = false) : gastkarte g v = nein := by
  unfold gastkarte
  have h18 : ¬ (18 ≤ g.lebensjahre) := by omega
  simp [h18, hl, ofBool, und]

/-- Das Beispiel der Gastkarte: 17 Jahre ohne Ausnahme (`nein`), 18 Jahre (`ja`), 17 Jahre als Lehrling (`ja`). -/
def gastBeispiel (lebensjahre : Nat) (lehrling : Bool) : Gast where
  lebensjahre := lebensjahre
  lehrlingOderFoerstersch := lehrling
  jahreskarteOesterreich := true
  auslaenderMitNachweis := false

theorem gast_17_nein : gastkarte (gastBeispiel 17 false) nein = nein := by decide

example := gast_unter_18_ohne_ausnahme (gastBeispiel 17 false) nein (by decide) rfl

/-- § 48 Abs 1: Lehrlinge sind von der Altersgrenze ausgenommen, nicht von der Jahresjagdkarte in Österreich. -/
theorem gast_lehrling_ohne_karte_nein :
    gastkarte { gastBeispiel 17 true with jahreskarteOesterreich := false } nein = nein := by decide

/-- § 48 Abs 3 Satz 2: Ein ausländischer Gast mit sonstigem Nachweis, ohne österreichische Jahresjagdkarte, ist `offen`. -/
theorem gast_auslaender_offen :
    gastkarte { gastBeispiel 30 false with jahreskarteOesterreich := false, auslaenderMitNachweis := true } nein = offen := by decide

theorem gast_18_ja : gastkarte (gastBeispiel 18 false) nein = ja := by decide

theorem gast_lehrling_17_ja : gastkarte (gastBeispiel 17 true) nein = ja := by decide

/-- § 41 Abs 2 lit b (ausgewiesen, entfaltet die Definition): Die längste Geltung ist zwei Wochen (14 Tage), die kürzeste ein Kalendertag. -/
theorem geltung_tage : Geltung.kalendertag.tage = 1 ∧ Geltung.zweiWochen.tage = 14 := by decide

/-- Schon der Tag des Beginns liegt im Zeitraum; vor dem 1. Jänner 2026 bleibt jede der drei Fristen `offen`. -/
theorem sperrfristen_erster_tag :
    sperreZ3 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = ja ∧
    sperreZ3a ⟨2021, 5, 15⟩ ⟨2025, 12, 31⟩ = offen ∧
    sperreZ3a ⟨2021, 5, 15⟩ ⟨2026, 1, 1⟩ = ja ∧
    zeitraumZ4 ⟨2021, 5, 15⟩ ⟨2025, 12, 31⟩ = offen ∧
    zeitraumZ4 ⟨2021, 5, 15⟩ ⟨2026, 1, 1⟩ = ja := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.SbgJagdG.Jagdkarte
