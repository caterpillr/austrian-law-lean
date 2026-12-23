import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Jagdgesetz: Landesjagdkarte, Verweigerung und Jagdgastkarte (§§ 50, 51, 53, 54 Wiener Jagdgesetz)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 14. Dezember 2026 (Abruf über `ris.py`). Dokumentnummern:
§ 50 (`LWI40008232`), § 51 (`LWI40008233`), § 53 (`LWI40008235`), § 54 (`LWI40008236`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 50 Abs 1:** „Personen, welche den Nachweis der jagdlichen Eignung (Abs. 3 und 4) und des Erlages des
  Mitgliedsbeitrages an den Wiener Landesjagdverband erbringen und bei denen keine Verweigerungsgründe (§ 53) vorliegen,
  ist auf Antrag vom Magistrat eine Landesjagdkarte auszustellen.“
* **§ 50 Abs 3 (Auszug):** Die Eignung wird bescheinigt, wenn der Bewerber „innerhalb der letzten zwölf Jahre die Jagdprüfung
  gemäß § 52 erfolgreich abgelegt oder innerhalb desselben Zeitraumes eine Jagdkarte des Landes Wien besessen hat oder
  einen der im Abs. 4 genannten Nachweise zu erbringen vermag.“
* **§ 51 Abs 1:** Gastkarten „a) an Personen, die eine in einem anderen Bundesland gültige Landesjagdkarte besitzen, oder
  b) an Personen, die ihren ordentlichen Wohnsitz im Ausland haben, im Besitz einer gültigen ausländischen Jagdkarte oder
  einer Bescheinigung, die gleichartige Rechte vermittelt, sind und den Abschluß einer ausreichenden
  Jagdhaftpflichtversicherung nachweisen.“
* **§ 51 Abs 2:** „Jagdgastkarten gelten für die Dauer von zwei Wochen ab Ausfolgung und nur für das darauf bezeichnete
  Jagdgebiet.“
* **§ 53 Abs 1 lit a und b:** Die Ausstellung ist zu verweigern: „a) Unmündigen, Entmündigten und Jugendlichen unter 16
  Jahren; b) Jugendlichen vom vollendeten 16. Lebensjahr bis zum vollendeten 18. Lebensjahr, wenn sie ohne Zustimmung des
  gesetzlichen Vertreters ansuchen oder keine nach den waffenrechtlichen Vorschriften erforderliche Ausnahmebewilligung zum
  Besitz von Jagdwaffen und Jagdmunition besitzen;“
* **§ 53 Abs 1 lit d:** „Personen, welche wegen eines Verbrechens, wegen eines Vergehens gegen Leib und Leben unter oder bei
  Verwendung von Schußwaffen […] rechtskräftig verurteilt worden sind, solange die Verurteilung nicht getilgt ist;“
* **§ 53 Abs 1 lit e:** „[…] wegen einer Übertretung dieses Gesetzes oder einer Tierschutzbestimmung, wenn durch diese
  Übertretung gegen die Weidgerechtigkeit verstoßen wurde oder die Tat sonst in verabscheuungswürdiger Weise begangen
  wurde oder wegen wiederholter Verletzung des Waffengesetzes 1996 […] oder einer Naturschutzbestimmung bestraft worden
  sind, auf die Dauer von drei Jahren ab Rechtskraft der letzten Bestrafung;“
* **§ 53 Abs 1 lit h:** „Personen, die nach ihrem bisherigen Verhalten keine Gewähr für eine ordnungsgemäße Ausübung der
  Jagd bieten;“
* **§ 53 Abs 2 (Auszug):** Verurteilungen im Sinne des lit d sind nicht zu berücksichtigen, wenn a) vom Ausspruch einer Strafe
  nach dem Jugendgerichtsgesetz abgesehen oder der Ausspruch vorbehalten wurde, oder b) nur eine Geldstrafe oder eine
  Freiheitsstrafe bis sechs Monate bedingt nachgesehen wurde, solange der Widerruf nicht rechtskräftig ist.

* **§ 54:** „Wenn bei dem Inhaber einer Landesjagdkarte ein Ausschließungsgrund nach § 53 eintritt, so hat der Magistrat die Landesjagdkarte zu entziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 beim VwGH (Normen `JagdG Wr §53` und `JagdG Wr 1948 §53`, Suchworte ‚Jagdkarte Wien‘): zwei Treffer,
87/03/0038 und 87/03/0041 (beide 17. 6. 1987). Gelesen ist der Rechtssatz zu 87/03/0038 (RIS `JWR_1987030038_19870617X01`), auf den 87/03/0041 verweist; er
betrifft die Gegenstandslosigkeit der Beschwerde nach Ablauf des Jagdjahres und keine Voraussetzung dieses Moduls. Eine Abfrage beim
Verwaltungsgericht Wien ist nicht erfolgt.

## Befunde

* **Zustimmung und Waffenausnahme (`sechzehn_grenze`):** Bei 16 und 17 Jahren verweigert § 53 Abs 1 lit b schon, wenn
  eines von beiden fehlt: die Zustimmung des gesetzlichen Vertreters, oder die waffenrechtliche Ausnahmebewilligung,
  soweit die waffenrechtlichen Vorschriften sie verlangen. Salzburg kennt keine Zustimmung des Vertreters, Kärnten und
  Wien verlangen sie.
* **Ab 18 ohne Zustimmung (`achtzehn_ohne_zustimmung_ja`):** Die Grenze liegt bei der Vollendung des 18. Lebensjahres.
* **Verurteilung nach lit d (`verurteilung_nein`, am Beispiel):** Eine nicht getilgte Verurteilung nach lit d verweigert die Karte. Der
  Verweigerungsgrund lit d gilt nicht bei den Fällen des Abs 2. Das Modell verlangt, dass der Aufrufer diese Fälle ausfiltert (Tatsache
  `litD`); es prüft sie nicht selbst.
* **Keine Gewähr ist eine Wertung (`keine_gewaehr_offen`):** Bleibt die Gewähr offen und fehlt sonst nichts, bleibt die Karte offen (am Beispiel); eine fehlende Tatsache gibt `nein`.
* **Gastkarte nur zwei Wochen:** Anders als in Kärnten (drei Tage oder zwei Wochen) und in Salzburg
  (ein Kalendertag oder zwei Wochen) gibt es in Wien nur die zweiwöchige Geltung.
* **Gastkarte: zwei Berechtigungswege (`gast_ohne_berechtigung`):** § 51 Abs 1 nennt die beiden Wege, auf denen ausgefolgt werden darf; zu anderen Personen sagt er nichts ausdrücklich, und das Modell antwortet dort nicht. Eine Altersgrenze nennt § 51 nicht (das zeigt der Satz nicht, er betrifft nur die beiden Wege);
  die des § 53 gilt für die Landesjagdkarte.

**Annahmen:** Alle Tatsachen sind Pflichtfelder ohne Voreinstellung. Die Verurteilungen und Bestrafungen nach lit d und
lit e (mit den Ausnahmen des Abs 2) gibt der Aufrufer als Tatsache ein. Die Gewähr
nach lit h ist eine Wertung. Die Dreijahresfrist der lit e und die Zwölfjahresfrist des § 50 Abs 3 rechnen `sperreLitE` und `eignungInZwoelfJahren`; ihr Ergebnis übernimmt der Aufrufer in `litE` und `eignung`.
**Geltung:** §§ 50, 51, 53 und 54 gelten in dieser Fassung seit 1. Jänner 2014; für Sachverhalte davor ist keine Aussage gemeint.

## Nicht modelliert

* § 50 Abs 2 (Gültigkeit nur mit Beitragsnachweis, Verlängerung), § 50 Abs 4 (Ersatznachweise), § 52 (Jagdprüfung im
  Einzelnen, Zulassung ab 16 und Zustimmung unter 18), § 53 Abs 3 (Fünf-Jahres-Prüfung durch den Magistrat).
* § 55 (Jagderlaubnisschein), § 56 bis § 61 (Landesjagdverband), die ermäßigte Landesjagdkarte für
  Bedienstete und Schüler forstlicher Stellen (§ 50 Abs 6).
* Die Beschränkung der Gastkarte auf das Jagdgebiet (§ 51 Abs 2, zweiter Halbsatz) und die Verzeichnispflicht (Abs 4), die Verweigerung und Einziehung von Gastkarten (§ 51 Abs 5).
* Die Verurteilungen nach lit d, die Abs 2 nicht berücksichtigt, und die Vorbehalte des Jugendgerichtsgesetzes:
  Der Aufrufer gibt `litD` nur ein, wenn die Verurteilung zählt.
* §§ 134 ff.: Die Gesamtfassung (Stand 14. Dezember 2026) nennt in § 134 nur das Inkrafttreten am 1. Jänner 1948 und Übergangsregeln dazu; zu §§ 50 bis 53 keine.
* Der Waffenrechtsteil: nur die Tatsache der Ausnahmebewilligung (`waffenAusnahme`) und der Besitzverbot-Tatbestand
  (lit g), kein Waffengesetz.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 50, 51, 53, 54 Wiener Jagdgesetz | `unter_sechzehn_nein`, `sechzehn_grenze`, `keine_gewaehr_offen`, `gast_ohne_berechtigung`

namespace AustrianLawLean.WrJagdG.Jagdkarte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen

/-- Beginn der Geltung der modellierten Fassung der §§ 50 bis 54: 1. Jänner 2014. -/
def giltAb : Datum := ⟨2014, 1, 1⟩

/-- Die Tatsachen über den Bewerber um eine Landesjagdkarte in Wien. Jedes Feld ist Pflicht (keine Voreinstellung). -/
structure Bewerber where
  /-- Vollendete Lebensjahre (§ 53 Abs 1 lit a und b). -/
  lebensjahre : Nat
  /-- Zustimmung des gesetzlichen Vertreters bei 16 und 17 Jahren (§ 53 Abs 1 lit b). -/
  zustimmungGesetzlicherVertreter : Bool
  /-- Die waffenrechtlichen Vorschriften verlangen eine Ausnahmebewilligung zum Besitz von Jagdwaffen (§ 53 Abs 1 lit b,
      „erforderliche“ Ausnahmebewilligung). -/
  waffenAusnahmeNoetig : Bool
  /-- Die Ausnahmebewilligung liegt vor (§ 53 Abs 1 lit b); ohne Bedarf ohne Belang. -/
  waffenAusnahme : Bool
  /-- Entmündigt: der Gesetzestext nennt „Entmündigten“ in lit a neben den Unmündigen; das Modell führt den Begriff
      unverändert als Tatsache (heute Erwachsenenvertretung, Annahme). -/
  entmuendigt : Bool
  /-- Nachweis der jagdlichen Eignung nach § 50 Abs 3 und 4 (Zwölf-Jahres-Frist oder ein Ersatz). -/
  eignung : Bool
  /-- Mitgliedsbeitrag an den Wiener Landesjagdverband erlegt (§ 50 Abs 1). -/
  beitrag : Bool
  /-- Geistige oder körperliche Mängel, die ein sicheres Führen eines Jagdgewehrs ausschließen (§ 53 Abs 1 lit c). -/
  maengel : Bool
  /-- Verurteilung nach § 53 Abs 1 lit d, solange nicht getilgt; die Fälle des Abs 2 sind hier nicht einzutragen. -/
  litD : Bool
  /-- Bestrafung nach § 53 Abs 1 lit e innerhalb von drei Jahren ab Rechtskraft (Weidgerechtigkeit, Verabscheuungswürdigkeit,
      wiederholte Verstöße). -/
  litE : Bool
  /-- Besitzverbot für Waffen nach dem Waffenrecht (§ 53 Abs 1 lit g). -/
  waffenVerbot : Bool
  /-- Die Fähigkeit zum Erwerb einer Jagdkarte ist durch Straferkenntnis für eine Dauer abgesprochen (§ 53 Abs 1 lit f). -/
  faehigkeitAbgesprochen : Bool
  /-- Ausschluss aus dem Wiener Landesjagdverband nach der Satzung, für die Dauer des Ausschlusses (§ 53 Abs 1 lit i). -/
  satzungAusschluss : Bool
  /-- Entzug oder Verweigerung in einem anderen Bundesland mangels Verläßlichkeit (§ 53 Abs 1 lit j). -/
  anderswoEntzogen : Bool
  /-- Keine Gewähr für eine ordnungsgemäße Ausübung der Jagd (§ 53 Abs 1 lit h): eine Wertung. -/
  keineGewaehr : Wertung
  deriving Repr

/-- § 53 Abs 1 lit a und b: unter 16 unzulässig, bei 16 und 17 ohne Zustimmung oder ohne erforderliche Ausnahmebewilligung. -/
def altersUnzulaessig (b : Bewerber) : Bool :=
  b.lebensjahre < 16
    || (b.lebensjahre < 18 && (!b.zustimmungGesetzlicherVertreter || (b.waffenAusnahmeNoetig && !b.waffenAusnahme)))

/-- § 53 Abs 1: die Tatsachen, die die Ausstellung verweigern (alle Buchstaben außer lit h). -/
def tatsachenVerweigern (b : Bewerber) : Bool :=
  altersUnzulaessig b || b.entmuendigt || b.maengel || b.litD || b.litE || b.waffenVerbot || b.faehigkeitAbgesprochen
    || b.satzungAusschluss || b.anderswoEntzogen

/-- § 53 Abs 1: Verweigerungsgrund. Eine feststehende Tatsache entscheidet, sonst bleibt die Gewähr (lit h) als Wertung. -/
def verweigerung (b : Bewerber) : Wertung :=
  oder (ofBool (tatsachenVerweigern b)) b.keineGewaehr

/-- § 50 Abs 1: Die Landesjagdkarte ist auf Antrag auszustellen (`ja`), nicht auszustellen (`nein`) oder offen. Fehlt der Nachweis
    der Eignung oder des Beitrags, ist das Ergebnis `nein`, auch wenn die Gewähr offen ist. -/
def landesjagdkarte (b : Bewerber) : Wertung :=
  und (ofBool (b.eignung && b.beitrag)) (nicht (verweigerung b))

/-- Musterbewerber: alle Tatsachen erfüllt, keine Verweigerungsgründe; Alter und Zustimmung wie angegeben. -/
def beispielBewerber (lebensjahre : Nat) (zustimmung ausnahme : Bool) (gewaehr : Wertung) : Bewerber where
  lebensjahre := lebensjahre
  zustimmungGesetzlicherVertreter := zustimmung
  waffenAusnahmeNoetig := true
  waffenAusnahme := ausnahme
  eignung := true
  beitrag := true
  entmuendigt := false
  maengel := false
  litD := false
  litE := false
  waffenVerbot := false
  faehigkeitAbgesprochen := false
  satzungAusschluss := false
  anderswoEntzogen := false
  keineGewaehr := gewaehr

/-- § 53 Abs 1 lit a: Unter 16 scheidet die Karte aus, auch mit Zustimmung und Ausnahme. -/
theorem unter_sechzehn_nein (b : Bewerber) (h : b.lebensjahre < 16) : landesjagdkarte b = nein := by
  have hv : tatsachenVerweigern b = true := by
    unfold tatsachenVerweigern altersUnzulaessig
    simp [h]
  unfold landesjagdkarte verweigerung
  rw [hv]
  cases b.eignung && b.beitrag <;> rfl

example := unter_sechzehn_nein (beispielBewerber 15 true true nein) (by decide)

/-- § 53 Abs 1 lit b: Mit 16 braucht es Zustimmung und Ausnahme; fehlt eines, ist die Karte `nein`. -/
theorem sechzehn_grenze :
    landesjagdkarte (beispielBewerber 16 true false nein) = nein ∧
    landesjagdkarte (beispielBewerber 16 false true nein) = nein ∧
    landesjagdkarte (beispielBewerber 16 true true nein) = ja := by
  decide

/-- § 53 Abs 1 lit b: Ab 18 ohne Zustimmung und ohne Ausnahme ist die Karte ausstellbar (Grenze: 18 Jahre). -/
theorem achtzehn_ohne_zustimmung_ja :
    landesjagdkarte (beispielBewerber 17 false false nein) = nein ∧
    landesjagdkarte (beispielBewerber 18 false false nein) = ja := by
  decide

/-- Ausgangsfall für die Beispiele: Ohne jeden Verweigerungsgrund ist die Karte auszustellen. -/
example : landesjagdkarte (beispielBewerber 30 false false nein) = ja := by decide

/-- § 53 Abs 1 lit d: Eine nicht getilgte Verurteilung verweigert die Karte. -/
theorem verurteilung_nein :
    landesjagdkarte { beispielBewerber 30 false false nein with litD := true } = nein := by
  decide

/-- § 53 Abs 1 lit h: Offene Gewähr lässt die Karte offen; die Tatsachen sind erfüllt. -/
theorem keine_gewaehr_offen :
    landesjagdkarte (beispielBewerber 30 false false offen) = offen := by
  decide

/-- § 50 Abs 1: Ohne Mitgliedsbeitrag nein, auch wenn die Gewähr offen ist. -/
theorem beitrag_fehlt_nein :
    landesjagdkarte { beispielBewerber 30 false false offen with beitrag := false } = nein := by
  decide

/-! ## Zeiträume (§§ 50 Abs 3, 53 Abs 1 lit e) und Entzug (§ 54) -/

/-- Liegt der `stichtag` in einem Zeitraum von `jahre` Jahren ab `beginn` („auf die Dauer von … Jahren ab“)? **Lesart:** Die Jahre enden mit Ablauf des Tages, der dem Beginn entspricht (§ 902 Abs 2 ABGB, Klemmregel); bloßer Zeitablauf, kein Werktag. -/
def imZeitraum (jahre : Nat) (beginn stichtag : Datum) : Bool := Datum.le beginn stichtag && Datum.le stichtag (Datum.plusJahre beginn jahre)

/-- § 53 Abs 1 lit e: Läuft die Sperre von drei Jahren ab Rechtskraft der letzten Bestrafung? Ergebnis für die Eingabe `litE`; vor dem Geltungsbeginn `offen`. -/
def sperreLitE (rechtskraft stichtag : Datum) : Wertung :=
  if Datum.lt stichtag giltAb then offen else ofBool (imZeitraum 3 rechtskraft stichtag)

/-- § 50 Abs 3: Liegt die Jagdprüfung oder der Besitz einer Wiener Jagdkarte (`zuletzt`: letzter solcher Tag) „innerhalb der letzten zwölf Jahre“? Ein `nein` sagt nichts über die Ersatznachweise des Abs 4. Vor dem Geltungsbeginn `offen`. -/
def eignungInZwoelfJahren (zuletzt stichtag : Datum) : Wertung :=
  if Datum.lt stichtag giltAb then offen else ofBool (imZeitraum 12 zuletzt stichtag)

/-- Beispiele (Grenztage beidseitig): Drei bzw. zwölf Jahre enden mit Ablauf des Jahrestags. -/
theorem fristen_grenzen :
    sperreLitE ⟨2023, 5, 15⟩ ⟨2026, 5, 15⟩ = ja ∧ sperreLitE ⟨2023, 5, 15⟩ ⟨2026, 5, 16⟩ = nein ∧
    eignungInZwoelfJahren ⟨2014, 6, 1⟩ ⟨2026, 6, 1⟩ = ja ∧ eignungInZwoelfJahren ⟨2014, 6, 1⟩ ⟨2026, 6, 2⟩ = nein ∧
    sperreLitE ⟨2012, 5, 15⟩ ⟨2013, 12, 31⟩ = offen ∧ sperreLitE ⟨2012, 5, 15⟩ ⟨2014, 1, 1⟩ = ja := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- § 54: Tritt beim Inhaber ein Ausschließungsgrund nach § 53 ein, ist die Landesjagdkarte zu entziehen. Eignung und Beitrag (§ 50) sind keine Gründe des § 53. -/
def entziehungGeboten (b : Bewerber) : Wertung := verweigerung b

/-- Beispiel: Ohne Beitrag gäbe es keine neue Karte, ein Entzugsgrund nach § 54 ist das aber nicht; eine Verurteilung nach lit d ist einer; eine offene Gewähr lässt den Entzug offen. -/
theorem entziehung_beispiele :
    landesjagdkarte { beispielBewerber 30 false false nein with beitrag := false } = nein ∧
    entziehungGeboten { beispielBewerber 30 false false nein with beitrag := false } = nein ∧
    entziehungGeboten { beispielBewerber 30 false false nein with litD := true } = ja ∧
    entziehungGeboten (beispielBewerber 30 false false offen) = offen := by
  decide

/-! ## Jagdgastkarte (§ 51) -/

/-- Die Tatsachen über den Gast (§ 51 Abs 1). Jedes Feld ist Pflicht. -/
structure Gast where
  /-- Gültige Landesjagdkarte eines anderen Bundeslandes (§ 51 Abs 1 lit a). -/
  anderesBundeslandLandesjagdkarte : Bool
  /-- Ordentlicher Wohnsitz im Ausland, gültige ausländische Jagdkarte und Haftpflicht (§ 51 Abs 1 lit b). -/
  auslandKarteUndHaftpflicht : Bool
  deriving Repr

/-- § 51 Abs 1 („darf … ausfolgen“): `some true`, wenn einer der beiden Wege gilt; `none` sonst, weil die Befugnis den Fall ohne beide Wege nicht ausdrücklich verbietet. -/
def gastberechtigt (g : Gast) : Option Bool :=
  if g.anderesBundeslandLandesjagdkarte || g.auslandKarteUndHaftpflicht then some true else none

/-- § 51 Abs 2: Die Gastkarte gilt zwei Wochen ab Ausfolgung. -/
def gastGeltungTage : Nat := 14

/-- § 51 Abs 1: Ohne beide Wege sagt das Modell nichts. -/
theorem gast_ohne_berechtigung (g : Gast) (h1 : g.anderesBundeslandLandesjagdkarte = false)
    (h2 : g.auslandKarteUndHaftpflicht = false) : gastberechtigt g = none := by
  simp [gastberechtigt, h1, h2]

example := gast_ohne_berechtigung ⟨false, false⟩ rfl rfl

/-- § 51 Abs 2: Die Geltung beträgt zwei Wochen (Definition; ausgewiesen, keine Aussage über das Recht). -/
theorem gast_zwei_wochen : gastGeltungTage = 14 := rfl

/-- Beispiele für beide Wege nach § 51 Abs 1. -/
theorem gast_beispiele :
    gastberechtigt { anderesBundeslandLandesjagdkarte := true, auslandKarteUndHaftpflicht := false } = some true ∧
    gastberechtigt { anderesBundeslandLandesjagdkarte := false, auslandKarteUndHaftpflicht := true } = some true ∧
    gastberechtigt { anderesBundeslandLandesjagdkarte := false, auslandKarteUndHaftpflicht := false } = none := by
  decide

/-- Schon der Tag des Beginns liegt im Zeitraum; Geltungsbeginn auch bei den zwölf Jahren. -/
theorem wien_fristen_erster_tag :
    sperreLitE ⟨2023, 5, 15⟩ ⟨2023, 5, 15⟩ = ja ∧
    eignungInZwoelfJahren ⟨2012, 1, 1⟩ ⟨2013, 12, 31⟩ = offen ∧
    eignungInZwoelfJahren ⟨2012, 1, 1⟩ ⟨2014, 1, 1⟩ = ja := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

/-- Jede Verweigerungstatsache verweigert für sich allein. -/
theorem jeder_grund_allein :
    tatsachenVerweigern { beispielBewerber 30 true true nein with entmuendigt := true } = true ∧
    tatsachenVerweigern { beispielBewerber 30 true true nein with maengel := true } = true ∧
    tatsachenVerweigern { beispielBewerber 30 true true nein with litD := true } = true ∧
    tatsachenVerweigern { beispielBewerber 30 true true nein with litE := true } = true ∧
    tatsachenVerweigern { beispielBewerber 30 true true nein with waffenVerbot := true } = true ∧
    tatsachenVerweigern { beispielBewerber 30 true true nein with faehigkeitAbgesprochen := true } = true ∧
    tatsachenVerweigern { beispielBewerber 30 true true nein with satzungAusschluss := true } = true ∧
    tatsachenVerweigern { beispielBewerber 30 true true nein with anderswoEntzogen := true } = true := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

end AustrianLawLean.WrJagdG.Jagdkarte
