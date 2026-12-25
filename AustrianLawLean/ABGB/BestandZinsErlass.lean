import AustrianLawLean.Grundlagen.Wertung

/-!
# Zinserlass, Gefahrtragung und Anzeige beim Bestandvertrag (§§ 1104 bis 1108 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), im Fünf u. zwanzigsten Hauptstück: § 1104 (`NOR12018833`, Überschrift „Fälle und Bedingungen einer Erlassung des Zinses.“), § 1105 (`NOR12018834`), § 1106 (`NOR12018835`), § 1107 (`NOR12018836`), § 1108 (`NOR12018837`). Die Erhaltungspflicht und die Zinsbefreiung bei sonstiger Unbrauchbarkeit (§ 1096) stehen in `ABGB.BestandErhaltungZinsbefreiung`; zu Lasten, Zins und Vorauszahlung siehe `ABGB.BestandZins`.

Zitate:
* **§ 1104 ABGB:** „Wenn die in Bestand genommene Sache wegen außerordentlicher Zufälle, als Feuer, Krieg oder Seuche, großer Überschwemmungen, Wetterschläge, oder wegen gänzlichen Mißwachses gar nicht gebraucht oder benutzt werden kann, so ist der Bestandgeber zur Wiederherstellung nicht verpflichtet, doch ist auch kein Miet- oder Pachtzins zu entrichten.“
* **§ 1105 ABGB:** „Behält der Mieter trotz eines solchen Zufalls einen beschränkten Gebrauch des Mietstückes, so wird ihm auch ein verhältnismäßiger Teil des Mietzinses erlassen. Dem Pächter gebührt ein Erlaß an dem Pachtzinse, wenn durch außerordentliche Zufälle die Nutzungen des nur auf ein Jahr gepachteten Gutes um mehr als die Hälfte des gewöhnlichen Ertrages gefallen sind. Der Verpächter ist so viel zu erlassen schuldig, als durch diesen Abfall an dem Pachtzinse mangelt.“
* **§ 1106 ABGB:** „Hat der Bestandnehmer unbestimmt alle Gefahren auf sich genommen; so werden darunter nur die Feuer-, und Wasserschäden und Wetterschläge verstanden. Andere außerordentliche Unglücksfälle kommen nicht auf seine Gefahr. Verbindet er sich aber ausdrücklich, auch alle andere außerordentliche Unglücksfälle zu tragen; so wird deßwegen noch nicht vermuthet, daß er auch für den zufälligen Untergang des ganzen Pachtstückes haften wolle.“
* **§ 1107 ABGB:** „Wird der Gebrauch oder Genuß des Bestandstückes nicht wegen dessen Beschädigung oder sonst entstandener Unbrauchbarkeit, sondern aus einem dem Bestandnehmer zugestoßenen Hindernisse oder Unglücksfalle vereitelt, oder waren zur Zeit der Beschädigung die Früchte von dem Grunde schon abgesondert, so fällt die widrige Ereignung dem Bestandnehmer allein zur Last. Er muß den Zins doch entrichten. Der Bestandgeber muß sich aber den ersparten Aufwand und die Vorteile, die er durch anderweitige Verwertung des Bestandstückes erlangt, anrechnen.“
* **§ 1108 ABGB:** „Behauptet der Pächter den Erlaß des ganzen Pachtzinses oder eines Theiles davon entweder aus dem Vertrage oder aus dem Gesetze; so muß er dem Verpächter ohne Zeitverlust den geschehenen Unglücksfall anzeigen, und die Begebenheit, wenn sie nicht landkündig ist, gerichtlich, oder wenigstens durch zwey sachkündige Männer erheben lassen; ohne diese Vorsicht wird er nicht angehört.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz und mit Text: `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`, je Norm die ersten zehn Treffer gelesen. Trefferzahlen: § 1104: 24, § 1105: 13, § 1106: 4, § 1107: 5, § 1108: 0. Nicht abgefragt: die Treffer jenseits der ersten zehn (§ 1104: 14, § 1105: 3), VwGH und VfGH.
* **§ 1104, OGH RS0020783** (`ECLI:AT:OGH0002:1987:RS0020783`, 4 Entscheidungen, zuletzt 2021): »Die Bedeutung des § 1104 ABGB besteht in der Durchbrechung der Erhaltungspflicht des Bestandgebers nach § 1096 ABGB. Die Aufzählung der außerordentlichen Zufälle ist keine erschöpfende.« **RS0133812** (`ECLI:AT:OGH0002:2021:RS0133812`, 18 Entscheidungen, zuletzt 2024): Zu den ausdrücklich genannten Elementarereignissen gehöre die „Seuche“, und COVID-19 sei ein solcher Fall; die hoheitlichen Eingriffe (Betretungsverbote) hätten zur Folge gehabt, dass die Objekte »gar nicht gebraucht oder benutzt werden« konnten. **RS0134341** (`ECLI:AT:OGH0002:2023:RS0134341`, 3 Entscheidungen, zuletzt 2024): Wurde ein Unternehmen im Bestandobjekt betrieben und für die Zeit eines pandemiebedingten Betretungsverbots ein Umsatzersatz bezogen, sei der Bestandgegenstand für diese Zeit nicht als vollständig unbrauchbar anzusehen. **RS0134318** (`ECLI:AT:OGH0002:2023:RS0134318`, 1 Entscheidung, 2023): Wurde der Bestandgegenstand während eines Betretungsverbots für andere vom Vertrag gedeckte Zwecke genutzt, könne unabhängig von der Wirtschaftlichkeit dieser Nutzung nicht vollständige Unbrauchbarkeit angenommen werden. **RS0021457** (`ECLI:AT:OGH0002:1990:RS0021457`, 22 Entscheidungen, zuletzt 2026): Im Fall eines außerordentlichen Zufalles könne der Bestandnehmer nur zwischen Rücktritt und Zinsbefreiung beziehungsweise Zinsminderung wählen. **RS0024896**, **RS0038602** (Besatzungsmacht), **RS0135400** (COFAG): nicht modelliert.
* **§ 1105, OGH RS0024906** (`ECLI:AT:OGH0002:1965:RS0024906`, 4 Entscheidungen, zuletzt 2025): »Satz 2 und 3 gilt auch für gewerbliche Pachtungen.« **RS0117582** (`ECLI:AT:OGH0002:2003:RS0117582`, 1 Entscheidung, 2003): Die besondere Regelung beim Pachtverhältnis nach § 1105 zweiter Satz durchbreche die nach § 1096 Abs 1 maßgebenden Grundsätze nur nach dem Eintritt eines außerordentlichen Zufalls nach § 1104. **RS0020820** (`ECLI:AT:OGH0002:1963:RS0020820`, 2 Entscheidungen, zuletzt 1968): Eine Zinsminderung komme nur in Betracht, wenn die Behinderung durch einen außerordentlichen Zufall verursacht worden ist. **RS0024625** (`ECLI:AT:OGH0002:1960:RS0024625`, 5 Entscheidungen, zuletzt 2024): Der Mieter, der die Wiederherstellung verhindert, habe keinen Anspruch auf Zinsminderung. **RS0020784**, **RS0024753**, **RS0024890**: nicht modelliert.
* **§ 1106, OGH RS0020817** (`ECLI:AT:OGH0002:1983:RS0020817`, 2 Entscheidungen, zuletzt 2024): Der Verlust der Gebrauchsfähigkeit wegen außerordentlicher Zufälle treffe den Eigentümer; der Mieter könne diese Gefahren vertraglich auf sich nehmen; dass er auch für den zufälligen Untergang haften wolle, werde selbst bei ausdrücklicher Übernahme anderer außerordentlicher Unglücksfälle nicht vermutet. **RS0020778** (`ECLI:AT:OGH0002:1983:RS0020778`, 3 Entscheidungen, zuletzt 1991): Die Überbürdung der Sachgefahr beim Leasingvertrag sei an § 1106 zu messen, der eine ausdrückliche Übernahme der Haftung für den Untergang verlange. **RS0024921**, **RS0030746**: nicht modelliert.
* **§ 1107, OGH RS0024926** (`ECLI:AT:OGH0002:1953:RS0024926`, 1 Entscheidung, 1953): Aus den Worten »ein dem Mieter zugestoßenes Hindernis oder Unglücksfall« ergebe sich, dass es sich um Ereignisse handeln muss, die nicht vom Willen des Mieters abhängig sind. **RS0024932** (`ECLI:AT:OGH0002:1952:RS0024932`, 1 Entscheidung, 1952): Der anzurechnende Vorteil könne auch darin liegen, dass der Bestandgeber seinem Sohn unentgeltlich das Wohnen ermöglichte; er sei mit dem Betrag zu veranschlagen, den der Mieter für die nicht benützten Räume zu entrichten gehabt hätte. **RS0024759**, **RS0012736**: nicht modelliert.
* **§ 1108:** 0 Treffer; es gibt keinen Rechtssatz, der den Paragraphen als Norm nennt.

## Spannungen

### § 1105: Die Pachtzinsminderung gilt auch für gewerbliche Pachtungen
**Art:** Ergänzung

**Wortlaut:** § 1105 „Dem Pächter gebührt ein Erlaß an dem Pachtzinse, wenn durch außerordentliche Zufälle die Nutzungen des nur auf ein Jahr gepachteten Gutes um mehr als die Hälfte des gewöhnlichen Ertrages gefallen sind.“ (`NOR12018834`)

**Rechtsprechung:** OGH RS0024906: »Satz 2 und 3 gilt auch für gewerbliche Pachtungen.«

**Modell:** Zwei Lesarten (`LesartPachtgut`, `erlassBerechtigt1105`): Nach der engen Lesart des Wortlauts („Gutes“) gilt der Erlass nur für landwirtschaftliche Pachtungen; nach der Rechtsprechung auch für gewerbliche. Sie weichen nur bei einer gewerblichen Pachtung ab (`lesarten_pachtgut_weichen_nur_ab`).

**Wortlautfragen** (nicht als Spannung geführt, weil Wortlaut und Rechtsprechung nicht belegt auseinandergehen):
* § 1104 nennt Feuer, Krieg, Seuche, große Überschwemmungen, Wetterschläge und gänzlichen Mißwachs „als“ Beispiele außerordentlicher Zufälle. Nach RS0020783 ist die Aufzählung nicht erschöpfend; das Modell führt die Beispiele als eigene Fälle und für jeden anderen Zufall die Wertung, ob er außerordentlich ist (`Zufallsart`, `ausserordentlich1104`).
* § 1104 „gar nicht gebraucht oder benutzt werden kann“: gänzliche Unbrauchbarkeit. Nach RS0134341 und RS0134318 liegt sie nicht vor, wenn der Gegenstand für andere vom Vertrag gedeckte Zwecke genutzt wurde; das Modell bildet das in `gaenzlichUnbrauchbar1104` ab. Eine bloß teilweise Unbrauchbarkeit regelt § 1105 Satz 1.
* § 1105 Satz 1: Das Maß des „verhältnismäßigen Teils“ nennt der Wortlaut nicht; das Modell nimmt das Verhältnis des beschränkten Gebrauchs zum vollen als Eingabe (Annahme 3).
* § 1105 Satz 3: „so viel zu erlassen schuldig, als durch diesen Abfall an dem Pachtzinse mangelt“: ob der ganze Abfall oder nur der Teil jenseits der Hälfte gemeint ist, sagt der Wortlaut nicht; kein gelesener Rechtssatz entscheidet es. Das Modell führt beide Lesarten (`LesartErlass`, `erlassPacht1105`, `lesarten_erlass_weichen_ab`).
* § 1105 „um mehr als die Hälfte“: Bei genau der Hälfte besteht kein Erlass (Grenze, `halbierung_kein_erlass`).
* § 1106 „unbestimmt alle Gefahren“ und „ausdrücklich, auch alle andere außerordentliche Unglücksfälle“: Das Modell unterscheidet nur die Übernahmeformen (`Uebernahme`); ob eine Klausel unbestimmt oder ausdrücklich ist, ist Auslegung des Vertrags.
* § 1106 „so wird deßwegen noch nicht vermuthet“: Das Modell gibt für den Untergang `nein` (nicht vermutet); eine ausdrückliche Übernahme des Untergangs bleibt möglich (RS0020817, RS0020778).
* § 1107 Satz 1 ist als Wenn-oder-Satz gebaut: „nicht wegen … Unbrauchbarkeit, sondern aus einem … Hindernisse … vereitelt, oder waren … die Früchte … schon abgesondert“. Das Modell liest: (nicht unbrauchbar und Hindernis) oder abgesondert.
* § 1107 Satz 2 und 3: „anrechnen“ mindert den Zins, höchstens auf null; der Wortlaut sagt dazu nichts, das Modell kürzt nie unter null (Annahme 4).
* § 1108 „landkündig“ und „zwey sachkündige Männer“: Das Modell nimmt beides als Eingabe.

## Befunde

* **§ 1104: Ist die Sache wegen eines außerordentlichen Zufalls gar nicht zu gebrauchen, entfallen die Wiederherstellungspflicht und der Zins (`befreiung_gdw`, `befreiung_genannte_zufaelle`, `gaenzlich_nicht_bei_anderer_nutzung`).**
* **§ 1105: Mieter: verhältnismäßiger Erlass bei beschränktem Gebrauch; Pächter: Erlass, wenn die Nutzung der nur auf ein Jahr gepachteten Sache um mehr als die Hälfte gefallen ist (`mieter_erlass_beispiele`, `mieter_voll_gebrauch_kein_erlass`, `mieter_ohne_gebrauch_voller_erlass`, `halbierung_kein_erlass`, `ueber_haelfte_erlass`, `paechter_erlass_beispiele`).**
* **§ 1106: Unbestimmte Übernahme aller Gefahren erfasst nur Feuer, Wasser und Wetter; andere außerordentliche Unglücksfälle nur bei ausdrücklicher Übernahme, der zufällige Untergang nur bei ausdrücklicher Übernahme gerade des Untergangs (`traegt_tabelle`, `unbestimmt_nur_feuer_wasser_wetter`, `untergang_nicht_vermutet`).**
* **§ 1107: Der Bestandnehmer trägt die Last bei einem in seiner Person liegenden Hindernis oder bei schon abgesonderten Früchten und muss den Zins zahlen, gemindert um ersparten Aufwand und Vorteile (`last_gdw`, `zins_nach_anrechnung_beispiele`, `anrechnung_hoechstens_bis_null`, `ohne_anrechnung_voller_zins`).**
* **§ 1108: Der Pächter wird nur gehört, wenn er ohne Zeitverlust angezeigt hat und das Ereignis landkündig war oder erhoben wurde (`gehoert_gdw`, `gehoert_beispiele`).**
* **Spannungen und Lesarten:** `lesarten_pachtgut_weichen_nur_ab`, `lesarten_erlass_weichen_ab`.

**Annahmen:** (1) Beträge sind in Cent (natürliche Zahlen); Divisionen runden ab. (2) Ob ein Zufall außerordentlich ist, ob ein Hindernis dem Bestandnehmer zugestoßen ist, ob angezeigt wurde, ob etwas landkündig ist, sind Tatsachen oder Wertungen und Eingaben; Wertungen sind `ja`, `nein`, `offen`. (3) Der verhältnismäßige Teil des Mietzinses bei beschränktem Gebrauch ist das Verhältnis des brauchbaren zum gesamten Gebrauchswert: Eingabe `gebrauchbar` zu `gesamt`; der Wortlaut nennt das Maß nicht. (4) Die Anrechnung nach § 1107 Satz 3 senkt den Zins höchstens auf null. (5) Der Erlass beim Pächter bemisst sich nach dem Verhältnis des Ertragsausfalls zum gewöhnlichen Ertrag (Lesart `verhaeltnis`) oder nach dem Teil des Ausfalls jenseits der Hälfte (Lesart `ueberHaelfte`). (6) `nein` einer Wertung zu einem Satz heißt nur, dass die Vorschrift die Rechtsfolge nicht anordnet. (7) Die Anzeige „ohne Zeitverlust“ ist eine Wertung und Eingabe; eine Frist nennt § 1108 nicht.

## Nicht modelliert

* § 1104: Die Durchbrechung der Erhaltungspflicht des § 1096 im Einzelnen (RS0020783), die Wahl zwischen Rücktritt (§ 1117) und Zinsbefreiung (RS0021457), die Beschlagnahme durch die Besatzungsmacht (RS0024896, RS0038602), die Förderungen nach dem COFAG-NoAG (RS0135400), die Rückforderung bereits gezahlten Zinses.
* § 1105: Die Verhinderung der Wiederherstellung durch den Mieter (RS0024625), Vereitelung des Gebrauchs durch den Vermieter (RS0020784), Kompensation und Mietzinsreserve (RS0024753, RS0024890), die Abgrenzung des gewöhnlichen Ertrages.
* § 1106: Die Auslegung von Haftungsklauseln im Einzelnen, der Leasingvertrag (RS0020778), Kriegsschäden (RS0024921, RS0030746).
* § 1107: Die Bewertung des Vorteils im Einzelnen (RS0024932), Unternehmenspacht (RS0024759), die Rückforderung bei zweitem Mieter (RS0012736).
* § 1108: Das gerichtliche Verfahren der Erhebung und die Qualifikation der Sachkundigen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1104 bis 1108 ABGB, OGH RS0020783, RS0024906, RS0020817 | `befreiung_gdw`, `befreiung_genannte_zufaelle`, `gaenzlich_nicht_bei_anderer_nutzung`, `mieter_voll_gebrauch_kein_erlass`, `mieter_ohne_gebrauch_voller_erlass`

namespace AustrianLawLean.ABGB.BestandZinsErlass

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Außerordentliche Zufälle (§ 1104) -/

/-- Art des Zufalls nach § 1104. -/
inductive Zufallsart where
  /-- Feuer. -/
  | feuer
  /-- Krieg. -/
  | krieg
  /-- Seuche (nach RS0133812 auch COVID-19). -/
  | seuche
  /-- Große Überschwemmung. -/
  | ueberschwemmung
  /-- Wetterschlag. -/
  | wetterschlag
  /-- Gänzlicher Mißwachs. -/
  | misswachs
  /-- Ein anderer Zufall; die Aufzählung ist nicht erschöpfend (RS0020783). -/
  | anderer
  deriving DecidableEq, Repr

/-- Ist der Zufall außerordentlich im Sinn der §§ 1104 bis 1106? Die genannten Fälle ja; für einen anderen entscheidet die Wertung `anderesAusserordentlich`. -/
def ausserordentlich1104 (z : Zufallsart) (anderesAusserordentlich : Wertung) : Wertung :=
  match z with
  | .anderer => anderesAusserordentlich
  | _ => .ja

/-- Ist die Sache gänzlich unbrauchbar im Sinn des § 1104? Wurde sie für andere vom Vertrag gedeckte Zwecke genutzt, nicht (RS0134318, RS0134341). Eingabe: ob sie trotz des Zufalls nicht benutzt werden konnte. -/
def gaenzlichUnbrauchbar1104 (nichtBenutzbar : Wertung) (anderweitigGenutzt : Bool) : Wertung :=
  nichtBenutzbar.und (Wertung.ofBool (!anderweitigGenutzt))

/-- Folge des § 1104: Wiederherstellungspflicht und Zins entfallen. -/
structure Befreiung1104 where
  /-- Der Zins ist nicht zu entrichten. -/
  zinsfrei : Wertung
  /-- Der Bestandgeber muss nicht wiederherstellen. -/
  ohneWiederherstellung : Wertung
  deriving DecidableEq, Repr

/-- § 1104: Kann die Sache wegen eines außerordentlichen Zufalls gar nicht gebraucht oder benutzt werden, ist der Bestandgeber zur Wiederherstellung nicht verpflichtet und ist kein Zins zu entrichten. -/
def befreiung1104 (ausserordentlich gaenzlichUnbrauchbar : Wertung) : Befreiung1104 :=
  let w := ausserordentlich.und gaenzlichUnbrauchbar
  ⟨w, w⟩

/-- **Befund (§ 1104):** Beide Folgen treten genau dann ein, wenn der Zufall außerordentlich und die Sache gänzlich unbrauchbar ist. -/
theorem befreiung_gdw (a g : Wertung) :
    ((befreiung1104 a g).zinsfrei = .ja ↔ a = .ja ∧ g = .ja) ∧
    ((befreiung1104 a g).ohneWiederherstellung = .ja ↔ a = .ja ∧ g = .ja) := by
  cases a <;> cases g <;> decide

/-- **Befund (§ 1104):** Die genannten Zufälle sind außerordentlich; der Seuche folgt die Befreiung, wenn die Sache gar nicht benutzbar ist. -/
theorem befreiung_genannte_zufaelle (w : Wertung) :
    ausserordentlich1104 .feuer w = .ja ∧ ausserordentlich1104 .krieg w = .ja ∧ ausserordentlich1104 .seuche w = .ja ∧
    ausserordentlich1104 .ueberschwemmung w = .ja ∧ ausserordentlich1104 .wetterschlag w = .ja ∧
    ausserordentlich1104 .misswachs w = .ja ∧ ausserordentlich1104 .anderer w = w ∧
    befreiung1104 (ausserordentlich1104 .seuche .nein) .ja = ⟨.ja, .ja⟩ := by
  cases w <;> decide

/-- **Befund (§ 1104 mit RS0134318, RS0134341):** Wurde die Sache für andere vom Vertrag gedeckte Zwecke genutzt, ist sie nicht gänzlich unbrauchbar, und § 1104 befreit nicht. -/
theorem gaenzlich_nicht_bei_anderer_nutzung (w : Wertung) :
    gaenzlichUnbrauchbar1104 w true = .nein ∧
    befreiung1104 .ja (gaenzlichUnbrauchbar1104 .ja true) = ⟨.nein, .nein⟩ ∧
    befreiung1104 .ja (gaenzlichUnbrauchbar1104 .ja false) = ⟨.ja, .ja⟩ := by
  cases w <;> decide

/-! ## Erlass bei Mieter und Pächter (§ 1105) -/

/-- Zinsrest des Mieters bei beschränktem Gebrauch: Mietzins mal brauchbarer Teil durch Gesamtgebrauch (Annahme 3). -/
def zinsRest1105 (zins gebrauchbar gesamt : Nat) : Nat := zins * gebrauchbar / gesamt

/-- § 1105 Satz 1: Erlass des Mieters bei beschränktem Gebrauch: der Teil des Mietzinses, der auf den nicht brauchbaren Teil entfällt. -/
def mieterErlass1105 (zins gebrauchbar gesamt : Nat) : Nat := zins - zinsRest1105 zins gebrauchbar gesamt

/-- **Befund (§ 1105 Satz 1):** Behält der Mieter den vollen Gebrauch, wird nichts erlassen. -/
theorem mieter_voll_gebrauch_kein_erlass (zins gesamt : Nat) (h : 0 < gesamt) : mieterErlass1105 zins gesamt gesamt = 0 := by
  simp [mieterErlass1105, zinsRest1105, Nat.mul_div_cancel _ h]

/-- **Befund (§ 1105 Satz 1):** Behält der Mieter keinerlei Gebrauch, wird der ganze Mietzins erlassen. -/
theorem mieter_ohne_gebrauch_voller_erlass (zins gesamt : Nat) : mieterErlass1105 zins 0 gesamt = zins := by
  simp [mieterErlass1105, zinsRest1105]

/-- Beispiele (Grenzen): Mietzins 1000 Cent; drei Viertel brauchbar: 250 erlassen; die Hälfte brauchbar: 500; alles brauchbar: 0; nichts brauchbar: 1000. -/
theorem mieter_erlass_beispiele :
    mieterErlass1105 1000 3 4 = 250 ∧ mieterErlass1105 1000 1 2 = 500 ∧
    mieterErlass1105 1000 4 4 = 0 ∧ mieterErlass1105 1000 0 4 = 1000 := by
  decide

/-- Lesart zu § 1105: Gilt der Erlass des Pächters nur für landwirtschaftliche oder auch für gewerbliche Pachtungen (RS0024906)? -/
inductive LesartPachtgut where
  /-- Nur das „Gut“ im engeren Sinn: landwirtschaftliche Pachtung. -/
  | nurLandwirtschaft
  /-- Auch gewerbliche Pachtungen. -/
  | auchGewerblich
  deriving DecidableEq, Repr

/-- Gegenstand der Pacht. -/
inductive Pachtart where
  /-- Landwirtschaftliches Gut. -/
  | landwirtschaftlich
  /-- Gewerbliche Pachtung. -/
  | gewerblich
  deriving DecidableEq, Repr

/-- § 1105 Satz 2: Gebührt dem Pächter ein Erlass? Voraussetzungen: außerordentlicher Zufall, Pacht nur auf ein Jahr, Nutzungen um mehr als die Hälfte des gewöhnlichen Ertrages gefallen (`2 * tatsächlich < gewöhnlich`), und Art der Pacht nach der Lesart. -/
def erlassBerechtigt1105 (l : LesartPachtgut) (art : Pachtart) (zufall : Wertung) (nurEinJahr : Bool) (gewoehnlich tatsaechlich : Nat) : Wertung :=
  let artOk : Bool :=
    match l, art with
    | .nurLandwirtschaft, .gewerblich => false
    | _, _ => true
  zufall.und (Wertung.ofBool (artOk && nurEinJahr && decide (2 * tatsaechlich < gewoehnlich)))

/-- **Befund (§ 1105 Satz 2, Grenze):** Bei genau der Hälfte des gewöhnlichen Ertrages gebührt kein Erlass, bei einer Einheit weniger schon. -/
theorem halbierung_kein_erlass (l : LesartPachtgut) (a : Pachtart) :
    erlassBerechtigt1105 l a .ja true 100 50 = .nein := by
  cases l <;> cases a <;> decide

/-- **Befund (§ 1105 Satz 2, Grenze):** Ist der Ertrag um mehr als die Hälfte gefallen (49 von 100), gebührt der Erlass bei landwirtschaftlicher Pacht auf ein Jahr; nicht bei längerer Pacht. -/
theorem ueber_haelfte_erlass (l : LesartPachtgut) :
    erlassBerechtigt1105 l .landwirtschaftlich .ja true 100 49 = .ja ∧
    erlassBerechtigt1105 l .landwirtschaftlich .ja false 100 49 = .nein ∧
    erlassBerechtigt1105 l .landwirtschaftlich .nein true 100 49 = .nein := by
  cases l <;> decide

/-- **Befund (§ 1105 Satz 2 mit RS0024906):** Bei einer gewerblichen Pachtung gebührt der Erlass nur nach der Lesart der Rechtsprechung, bei einer landwirtschaftlichen nach beiden. -/
theorem gewerbliche_pacht_nach_lesart :
    erlassBerechtigt1105 .nurLandwirtschaft .gewerblich .ja true 100 40 = .nein ∧
    erlassBerechtigt1105 .auchGewerblich .gewerblich .ja true 100 40 = .ja ∧
    erlassBerechtigt1105 .nurLandwirtschaft .landwirtschaftlich .ja true 100 40 = .ja := by
  decide

/-- **Befund (Spannung zu § 1105):** Die Lesarten weichen nur bei einer gewerblichen Pachtung ab. -/
theorem lesarten_pachtgut_weichen_nur_ab (a : Pachtart) (z : Wertung) (e : Bool) (g t : Nat)
    (h : erlassBerechtigt1105 .nurLandwirtschaft a z e g t ≠ erlassBerechtigt1105 .auchGewerblich a z e g t) :
    a = .gewerblich := by
  cases a <;> simp_all [erlassBerechtigt1105]

/-- Lesart zu § 1105 Satz 3: Wie viel ist dem Pächter zu erlassen? -/
inductive LesartErlass where
  /-- Der ganze Abfall: Pachtzins mal Abfall durch gewöhnlichen Ertrag. -/
  | verhaeltnis
  /-- Nur der Teil des Abfalls jenseits der Hälfte. -/
  | ueberHaelfte
  deriving DecidableEq, Repr

/-- § 1105 Satz 3: Betrag des Erlasses, wenn der Anspruch besteht (`erlassBerechtigt1105 = ja`); die Berechtigung ist getrennt zu prüfen. Eingaben in Cent und in Ertragseinheiten, Annahme 5. -/
def erlassPacht1105 (l : LesartErlass) (pachtzins gewoehnlich tatsaechlich : Nat) : Nat :=
  match l with
  | .verhaeltnis => pachtzins * (gewoehnlich - tatsaechlich) / gewoehnlich
  | .ueberHaelfte => pachtzins * (gewoehnlich - 2 * tatsaechlich) / (2 * gewoehnlich)

/-- **Befund (Lesarten zu § 1105):** Pachtzins 1000 Cent, gewöhnlicher Ertrag 100, tatsächlich 40: Nach der einen Lesart 600, nach der anderen 100 erlassen; bei tatsächlich 0 jeweils der ganze Zins nach der ersten (1000), nach der zweiten 500. -/
theorem lesarten_erlass_weichen_ab :
    erlassPacht1105 .verhaeltnis 1000 100 40 = 600 ∧ erlassPacht1105 .ueberHaelfte 1000 100 40 = 100 ∧
    erlassPacht1105 .verhaeltnis 1000 100 0 = 1000 ∧ erlassPacht1105 .ueberHaelfte 1000 100 0 = 500 := by
  decide

/-! ## Gefahrtragung (§ 1106) -/

/-- Wie hat der Bestandnehmer Gefahren übernommen? -/
inductive Uebernahme where
  /-- Keine Übernahme. -/
  | keine
  /-- Unbestimmt alle Gefahren. -/
  | unbestimmtAlle
  /-- Ausdrücklich auch alle andere außerordentliche Unglücksfälle. -/
  | ausdruecklichAlleAndere
  /-- Ausdrücklich auch den zufälligen Untergang des ganzen Pachtstückes. -/
  | ausdruecklichAuchUntergang
  deriving DecidableEq, Repr

/-- Art des Unglücksfalls. -/
inductive Unglueck where
  /-- Feuer, Wasserschäden und Wetterschläge. -/
  | feuerWasserWetter
  /-- Ein anderer außerordentlicher Unglücksfall. -/
  | andererAusserordentlicher
  /-- Zufälliger Untergang des ganzen Pachtstückes. -/
  | untergang
  deriving DecidableEq, Repr

/-- § 1106: Trägt der Bestandnehmer die Gefahr? `ja`: ordnet § 1106 sie ihm zu; `nein`: nicht (der Vermieter oder niemand nach § 1106; beim Untergang: nicht vermutet). -/
def traegtBestandnehmer1106 (u : Uebernahme) (g : Unglueck) : Wertung :=
  match u, g with
  | .keine, _ => .nein
  | .unbestimmtAlle, .feuerWasserWetter => .ja
  | .unbestimmtAlle, _ => .nein
  | .ausdruecklichAlleAndere, .untergang => .nein
  | .ausdruecklichAlleAndere, _ => .ja
  | .ausdruecklichAuchUntergang, _ => .ja

/-- **Befund (§ 1106):** Die Wahrheitstabelle der Gefahrtragung. -/
theorem traegt_tabelle :
    traegtBestandnehmer1106 .keine .feuerWasserWetter = .nein ∧
    traegtBestandnehmer1106 .unbestimmtAlle .feuerWasserWetter = .ja ∧
    traegtBestandnehmer1106 .unbestimmtAlle .andererAusserordentlicher = .nein ∧
    traegtBestandnehmer1106 .ausdruecklichAlleAndere .andererAusserordentlicher = .ja ∧
    traegtBestandnehmer1106 .ausdruecklichAlleAndere .feuerWasserWetter = .ja ∧
    traegtBestandnehmer1106 .ausdruecklichAuchUntergang .untergang = .ja := by
  decide

/-- **Befund (§ 1106 Satz 1 und 2):** Die unbestimmte Übernahme aller Gefahren erfasst nur Feuer, Wasser und Wetter. -/
theorem unbestimmt_nur_feuer_wasser_wetter (g : Unglueck) :
    traegtBestandnehmer1106 .unbestimmtAlle g = .ja ↔ g = .feuerWasserWetter := by
  cases g <;> decide

/-- **Befund (§ 1106 Satz 3):** Auch die ausdrückliche Übernahme aller anderen außerordentlichen Unglücksfälle lässt den zufälligen Untergang nicht vermuten; nur die ausdrückliche Übernahme des Untergangs trägt ihn. -/
theorem untergang_nicht_vermutet (u : Uebernahme) :
    traegtBestandnehmer1106 u .untergang = .ja ↔ u = .ausdruecklichAuchUntergang := by
  cases u <;> decide

/-! ## Hindernis beim Bestandnehmer und Anrechnung (§ 1107) -/

/-- § 1107 Satz 1: Fällt die widrige Ereignung dem Bestandnehmer allein zur Last? Ja, wenn der Gebrauch nicht wegen Beschädigung oder sonst entstandener Unbrauchbarkeit, sondern aus einem dem Bestandnehmer zugestoßenen Hindernis vereitelt wurde, oder die Früchte schon abgesondert waren. Das Hindernis darf nicht vom Willen des Bestandnehmers abhängen (RS0024926). -/
def last1107 (unbrauchbar : Bool) (hindernis : Wertung) (vomWillenAbhaengig fruechteAbgesondert : Bool) : Wertung :=
  ((Wertung.ofBool (!unbrauchbar)).und (hindernis.und (Wertung.ofBool (!vomWillenAbhaengig)))).oder (Wertung.ofBool fruechteAbgesondert)

/-- **Befund (§ 1107 Satz 1):** Die Last liegt beim Bestandnehmer genau dann, wenn (nicht unbrauchbar, Hindernis, vom Willen unabhängig) oder die Früchte abgesondert waren. -/
theorem last_gdw (u : Bool) (h : Wertung) (w f : Bool) :
    last1107 u h w f = .ja ↔ ((u = false ∧ h = .ja ∧ w = false) ∨ f = true) := by
  cases u <;> cases h <;> cases w <;> cases f <;> decide

/-- § 1107 Satz 2 und 3: Der Bestandnehmer muss den Zins entrichten; der Bestandgeber muss den ersparten Aufwand und die Vorteile aus anderweitiger Verwertung anrechnen (höchstens bis null, Annahme 4). -/
def zinsNachAnrechnung1107 (zins ersparterAufwand vorteile : Nat) : Nat := zins - (ersparterAufwand + vorteile)

/-- **Befund (§ 1107 Satz 3):** Ohne ersparten Aufwand und Vorteile ist der volle Zins zu entrichten. -/
theorem ohne_anrechnung_voller_zins (zins : Nat) : zinsNachAnrechnung1107 zins 0 0 = zins := by
  simp [zinsNachAnrechnung1107]

/-- **Befund (§ 1107 Satz 3):** Die Anrechnung kürzt den Zins höchstens auf null. -/
theorem anrechnung_hoechstens_bis_null (z a v : Nat) (h : z ≤ a + v) : zinsNachAnrechnung1107 z a v = 0 := by
  simp [zinsNachAnrechnung1107]
  omega

/-- Beispiele (Grenzen): Zins 1000; ersparter Aufwand 200 und Vorteil 300: 500 zu entrichten; Anrechnung genau 1000: 0; Anrechnung 1001: 0. -/
theorem zins_nach_anrechnung_beispiele :
    zinsNachAnrechnung1107 1000 200 300 = 500 ∧ zinsNachAnrechnung1107 1000 400 600 = 0 ∧
    zinsNachAnrechnung1107 1000 400 601 = 0 ∧ zinsNachAnrechnung1107 1000 400 599 = 1 := by
  decide

/-! ## Anzeige und Erhebung beim Pächter (§ 1108) -/

/-- Wie wurde die Begebenheit erhoben? -/
inductive Erhebung where
  /-- Gerichtlich. -/
  | gerichtlich
  /-- Durch zwei sachkundige Männer. -/
  | zweiSachkundige
  /-- Gar nicht. -/
  | keine
  deriving DecidableEq, Repr

/-- § 1108: Wird der Pächter mit seinem Anspruch auf Erlass aus Vertrag oder Gesetz gehört? Er muss dem Verpächter ohne Zeitverlust angezeigt und, wenn die Begebenheit nicht landkündig ist, sie gerichtlich oder durch zwei Sachkundige haben erheben lassen. `nein` heißt nur, dass § 1108 ihn nicht hört. -/
def gehoert1108 (angezeigtOhneZeitverlust : Wertung) (landkuendig : Bool) (e : Erhebung) : Wertung :=
  angezeigtOhneZeitverlust.und (Wertung.ofBool (landkuendig || e != .keine))

/-- **Befund (§ 1108):** Der Pächter wird gehört genau dann, wenn feststeht, dass er angezeigt hat und das Ereignis landkündig war oder erhoben wurde. -/
theorem gehoert_gdw (a : Wertung) (l : Bool) (e : Erhebung) :
    gehoert1108 a l e = .ja ↔ a = .ja ∧ (l = true ∨ e ≠ .keine) := by
  cases a <;> cases l <;> cases e <;> decide

/-- Beispiele: Landkündig ohne Erhebung genügt; nicht landkündig ohne Erhebung nicht; ohne Anzeige nie; ist die Anzeige offen, bleibt es offen. -/
theorem gehoert_beispiele :
    gehoert1108 .ja true .keine = .ja ∧ gehoert1108 .ja false .keine = .nein ∧
    gehoert1108 .ja false .zweiSachkundige = .ja ∧ gehoert1108 .nein true .gerichtlich = .nein ∧
    gehoert1108 .offen false .gerichtlich = .offen := by
  decide

end AustrianLawLean.ABGB.BestandZinsErlass
