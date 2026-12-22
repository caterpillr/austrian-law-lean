import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EO.Bewilligung7

/-!
# Fristende an einem freien Tag im Exekutionsverfahren (§ 78 Abs 1 EO mit § 126 Abs 2 ZPO, § 903 ABGB, Art 5 EuFrÜb)

Die Exekutionsordnung sagt nicht selbst, was gilt, wenn eine Frist an einem Samstag, Sonntag, Feiertag oder Karfreitag endet. Das Modul ordnet jeder Frist eine Art zu (`Art78`) und rechnet daraus das Ende (`ende78`). Welche Art eine Frist hat, wählt das Modul der jeweiligen Bestimmung sichtbar; eine Voreinstellung gibt es nicht. Belege und Gegenargumente stehen hier einmal für alle Module der EO.

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 78 (`NOR40233593`).

Zitierte Normen außerhalb der Fassung: ZPO § 126 (`NOR40138482`), ABGB § 903 (`NOR12018627`), Europäisches Übereinkommen über die Berechnung von Fristen Art 5 (`NOR12010626`); die Rechenregeln selbst stehen in `Grundlagen.Fristende`.

Zitate:
* **§ 78 EO:**
  * § 78 Abs 1: „Soweit in diesem Bundesgesetz nichts anderes angeordnet ist, sind auf das Verfahren die Jurisdiktionsnorm, die Zivilprozessordnung und ihre Einführungsgesetze sinngemäß anzuwenden.“

## Rechtsprechung

Abgefragt am 22. Dezember 2026 im RIS (Justiz), Rechtssätze und Entscheidungstexte; Kommentare sind nicht eingesehen.

* **OGH 3 Ob 37/91** (24. 4. 1991, `JJT_19910424_OGH0002_0030OB00037_9100000_000`), Überbot nach § 196 EO, Ende der 14 Tage am 1. Jänner 1991: »Die Ausführungen des Rekursgerichtes über die Rechtzeitigkeit des Überbotes entsprechen den Bestimmungen des § 126 Abs 2 und § 125 Abs 1 ZPO iVm § 78 EO und der ständigen Rechtsprechung«. Einordnung: § 126 Abs 2 ZPO gilt auch für eine Frist, die die EO selbst bestimmt. Die dort genannten älteren Fundstellen sind nicht gelesen.
* **OGH 3 Ob 60/84** (13. 6. 1984, `JJT_19840613_OGH0002_0030OB00060_8400000_000`), Rekurs gegen die zwangsweise Pfandrechtsbegründung: »Nach dem gemäß § 78 EO auch im Exekutionsverfahren anzuwendenden § 126 Abs 2 ZPO ist vielmehr der nächste Werktag als letzter Tag der Frist anzusehen, wenn ihr Ende auf einen Sonntag oder Feiertag fällt.« Einordnung: Entschieden ist, dass die Frist nach der EO und nicht nach dem GBG zu berechnen ist; den freien Endtag nennt der OGH dabei mit, im Fall endete die Frist an einem Werktag. Samstag und Karfreitag folgten damals aus einem eigenen Gesetz, heute aus § 126 Abs 2 ZPO.
* **OGH 7 Ob 157/07z** (26. 9. 2007, `JJT_20070926_OGH0002_0070OB00157_07Z0000_000`): Für »alle materiell-rechtlichen Fristen des Privatrechts« gilt »nach § 903 Satz 3 ABGB und Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen« eine Ablaufhemmung (Wortlaut in `Grundlagen.Fristende`).
* **OGH 7 Ob 718/87** (26. 11. 1987, `JJT_19871126_OGH0002_0070OB00718_8700000_000`): Die zweijährige Anfechtungsfrist der AnfO mit Ende an einem Sonntag lief »in analoger Anwendung des § 903 dritter Satz ABGB« erst am nächsten Werktag ab (Wortlaut in `Anfechtungsfrist444`). Einordnung: Hilfsbegründung; die Klage war schon aus einem anderen Grund rechtzeitig.
* **LG 6 R 254/08g** (23. 9. 2008, `JJT_20080923_LG00469_00600R00254_08G0000_000`, zweite Instanz): Rekursfrist im Exekutionsverfahren, ebenso nach § 126 Abs 2 ZPO über § 78 EO.

## Spannungen und Lesarten

### § 126 Abs 2 ZPO gilt für die Überbotsfrist, die §§ 123 bis 129 ZPO gelten nicht für die Frist des § 575 ZPO
**Art:** Höchstgericht
**Stellen:** § 78 Abs 1 EO, OGH 3 Ob 37/91, OGH 3 Ob 179/07f
**Modell:** OGH 3 Ob 179/07f (27. 2. 2008, `JJT_20080227_OGH0002_0030OB00179_07F0000_000`) rechnet die Sechsmonatsfrist des § 575 ZPO zum Exekutionsverfahren und lehnt »eine Anwendung der eben ausschließlich auf den Prozessablauf abgestellten Bestimmungen der §§ 123 bis 129 ZPO« ab. 3 Ob 37/91 wendet § 126 Abs 2 ZPO auf die Überbotsfrist an. Die Sachverhalte unterscheiden sich: § 575 ZPO betrifft die Zeit vor dem Exekutionsantrag und dort ging es um die Hemmung durch die verhandlungsfreie Zeit, nicht um einen freien Endtag; das Überbot fällt in ein laufendes Verfahren. Das Modell folgt für Handlungen gegenüber dem Gericht im laufenden Verfahren 3 Ob 37/91 (`Art78.verfahren`). Folgte man der anderen Linie, bliebe es nach Art 5 des Übereinkommens an Samstagen, Sonntagen und Feiertagen beim selben Ende, nur ein Ende am Karfreitag wäre offen (`verfahren_wie_materiell`, `materiell_spaet_ist_verfahren`).

### Ein bloßer Zeitablauf rückt nicht
**Art:** Analogie
**Stellen:** § 78 Abs 1 EO, Art 5 EuFrÜb
**Modell:** Art 5 des Übereinkommens spricht von einer Frist, „vor deren Ablauf eine Handlung vorzunehmen ist“. Sperren, Wartezeiten und Mindestabstände sind keine solchen Fristen; das Modell lässt ihr Ende stehen (`Art78.zeitablauf`). So rechnen die Wartezeiten und Sperren der §§ 18 Abs 3, 45a Abs 1 Satz 2, 148 Z 2, 158 Abs 2, 252e und 336 Abs 3, die Löschung nach § 71a, der Mindestabstand des § 273 Abs 1 und die Auflage nach § 476 Abs 1. Anders eine Höchstdauer, bis zu deren Ende jemand leisten muss: Nach § 304 Satz 3 darf der Drittschuldner höchstens acht Wochen zuwarten, dann hat er zu leisten; das ist eine Leistungsfrist (`Art78.materiell`). Dass ein bloßer Zeitablauf nicht rückt, ist unsere Lesart; eine Entscheidung zur EO ist nicht gefunden (RIS Justiz, 22. Dezember 2026, 15 Abfragen in Rechtssätzen und Entscheidungstexten: Sperrfrist, Wartefrist, §§ 45a, 200 Z 3 aF, 207 aF, 261 Abs 5, 273, 377 Abs 4 und 400 EO, § 903 ABGB, § 126 ZPO). Gegenlesart: § 126 Abs 2 ZPO nennt nur „das Ende einer Frist“ und unterscheidet nicht danach, ob bis dahin jemand handeln muss; dann rückte auch dieses Ende auf den nächsten Werktag.

### Drei Höchstdauern bleiben offen
**Art:** Analogie
**Stellen:** § 264a EO, § 275a Abs 2 EO, § 277 Abs 3 Z 4 EO, § 304 EO
**Modell:** Auch diese Zeiten begrenzen nur eine Dauer, an ihnen hängt aber eine Handlung. Nach §§ 264a und 275a Abs 2 darf das Organ eine Zeit lang innehalten und hat danach den Verkauf anzuordnen oder zu versteigern. Das gleicht § 304 Satz 3, wo der Drittschuldner nach dem Zuwarten zu leisten hat; dort rückt das Ende. Dagegen spricht, dass hier nur das Zuwarten begrenzt ist und bis zu seinem Ende niemand handeln muss. Bei § 277 Abs 3 Z 4 fallen die Gebote in die Zeit, sie sind Handlungen vor ihrem Ablauf. Dagegen spricht, dass der Text die Dauer begrenzt, die das Organ vorher festlegt; es kann ein Ende an einem Werktag wählen. Text und Rechtsprechung entscheiden das nicht, das Modell lässt das Ende an einem freien Tag offen (`Art78.ungeklaert`).

### Drei Sperren der Ausfolgung bleiben offen
**Art:** Höchstgericht
**Stellen:** § 261 Abs 5 EO, § 377 Abs 4 EO, § 400 EO, OGH 6 Ob 594/92
**Modell:** Nach dem Wortlaut sind auch das Sperren („darf … erst nach Ablauf“). OGH 6 Ob 594/92 (29. 10. 1992, `JJT_19921029_OGH0002_0060OB00594_9200000_000`) lässt aber zu § 400 dahinstehen, ob die Frist »als eine materiellrechtliche Ausschlußfrist gedeutet oder als verfahrensrechtliche Frist gesehen wird«; zum freien Endtag sagt er nichts. In beiden Deutungen rückte das Ende. Das Modell lässt §§ 377 Abs 4 und 400 deshalb offen (`Art78.ungeklaert`). § 261 Abs 5 behandelt es gleich; das ist eine eigene Annahme ohne Entscheidung: Nach Satz 2 ist auf die Frist aufmerksam zu machen, sie dient also einer Handlung, dem Antrag auf Aufschiebung.

## Befunde

* **Ob prozessual oder materiell, zählt nur am Karfreitag (`verfahren_wie_materiell`):** Liegt zwischen dem rechnerischen und dem verschobenen Ende kein Karfreitag, ergeben § 126 Abs 2 ZPO und Art 5 des Übereinkommens in jedem Jahr denselben Tag.
* **Der Karfreitag (`materiell_spaet_ist_verfahren`, `ende78_beispiele`):** Gilt der Karfreitag nach dem Übereinkommen als freier Tag, stimmen beide Regeln überall überein; sonst bleibt ein materielles Ende am Karfreitag stehen.
* **Der offene Rahmen (`ungeklaert_zwischen`):** Wo die Art der Frist offen ist, reicht der Rahmen vom rechnerischen Ende bis zum Ende nach § 126 Abs 2 ZPO.

## Modellumfang

**Annahmen:**
* **Eine Handlung gegenüber dem Gericht im laufenden Verfahren hat eine verfahrensrechtliche Frist:** Entschieden ist für das Überbot (§ 196) der freie Endtag (3 Ob 37/91). Für den Rekurs (§ 89 Abs 2) ist entschieden, dass die Frist nach der EO zu berechnen ist; den freien Endtag nennt 3 Ob 60/84 dabei mit, der Fall hatte keinen. Für die übrigen Fristen dieser Art ist es eine Folgerung aus dem Wortlaut des § 78 Abs 1 EO und diesen beiden Entscheidungen.
* **Der Erlag bei Gericht im laufenden Verfahren gilt als Verfahrenshandlung:** Sicherheit, Kostenvorschuss und Vadium (§ 44 Abs 2 Z 3, § 79 Abs 2, § 196 Abs 1 Satz 2, § 352b Z 4) sichern einen Antrag, ein Gebot oder den Fortgang des Verfahrens. Das Meistbot (§ 201 Abs 1, mit §§ 202 und 205) ist anders behandelt: Es ist der Kaufpreis, sein Erlag erfüllt eine Zahlungspflicht, und § 201 Abs 3 knüpft an dieselbe Zahlung Zinsen. Weil die Einordnung streitig sein kann, ist seine Frist `materiell`; der Unterschied zeigt sich nur am Karfreitag.
* **Eine Frist für eine Handlung gegenüber dem Gegner oder einem Dritten, für eine Zahlung oder eine Abholung ist materiell, ebenso eine mit streitiger Einordnung:** §§ 7 Abs 2, 27a Abs 4, 136 Abs 2, 151, 152, 201 Abs 3, 228, 235, 278 Abs 2, 281, 281a, 282b, 292j Abs 2, 301, 303 Abs 2, 304, 340, 354, 382f Abs 4 und 434. Für diese Fristen gibt es keine Entscheidung zum freien Endtag; es ist eine Folgerung aus 7 Ob 157/07z. Nur zur Anfechtungsfrist (§ 444) äußert sich der OGH selbst, in einer Hilfsbegründung zur AnfO und nur für den Sonntag (7 Ob 718/87). Auch die Fristen für den Drittschuldner (§§ 301, 328 Abs 5, 385 Abs 4) stehen hier, obwohl er sich in § 301 dem Gericht gegenüber erklärt: Er ist nicht Partei des Verfahrens. Eine Handlung bei Gericht betreffen auch §§ 151 und 152 (Präklusivfrist, OGH RS0002985), § 228 (Frist des Grundbuchsrechts), § 235 (Erlag des Meistbotsrests, wie § 201) und § 282b (der Versteigerer überweist den Erlös dem Gericht). Zu § 282b: Der Versteigerer ist wie der Drittschuldner nicht Partei, er liefert fremdes Geld ab, und die Folge der Säumnis sind Verzugszinsen, kein Verlust einer Verfahrenshandlung. Gegenlesart: Die Überweisung geht im laufenden Verfahren an das Gericht und wäre wie der übrige Erlag bei Gericht eine Verfahrenshandlung. Streitig ist auch § 27a Abs 4 (Begründung in `Mitwirkung27a`). Wer diese Fristen als Verfahrensfristen liest, kommt nur am Karfreitag zu einem anderen Ergebnis (`verfahren_wie_materiell`).
* **Der Samstag** steht in § 126 Abs 2 ZPO und in Art 5 des Übereinkommens, nicht aber in § 903 Satz 3 ABGB; für materielle Fristen gilt die Regel des Zivilrechts aus `Grundlagen.Fristende`.
* Tage als `Tag` ab dem 1. Jänner 2000; das rechnerische Ende (§ 125 ZPO, § 902 ABGB) rechnet das Modul der jeweiligen Bestimmung.

## Mutationstest

`tools/mutiere.py` erzeugt für `ende78` nur drei ungültige Mutanten. Handmutanten: jeder der vier Zweige mit der Regel eines anderen oder mit dem rechnerischen Ende, 8 Mutanten, alle getötet.

Die mit diesem Baustein umgestellten Definitionen (22. Dezember 2026, `-j 1`): In jeder die Art `verfahren` einzeln gegen `ungeklaert` getauscht, 48 Handmutanten, alle getötet (jede umgestellte Frist hat ein Beispiel mit freiem Endtag). `tools/mutiere.py` mit `--def` in 24 Modulen: 257 Mutanten, 180 gültig, 171 getötet, 9 überlebt, 77 ungültig. Kein Überlebender ändert ein Ergebnis: in `Aufschiebung42.wiederaufnahmeOhneSicherheit44` und `Kosten74.erloschen74` (dort zweimal) und in `Zuschlag182.wochenEnde187a` ‚<‘ gegen ‚≤‘ (bei gleichem Tag dasselbe Ergebnis); in `Schaetzung140.ergaenzung145` und `Freihandverkauf335.uebergabe335` vertauschte Glieder des Kleene-‚und‘ (kommutativ); in `Verwalter79.umfang79` dreimal der Zweig für ein offenes Ende (bei einer Verfahrensfrist nicht erreichbar).

Nachlauf nach dem Review: 58 Handmutanten, alle getötet. 43 tauschen in den Verfahrensfristen `verfahren` gegen `materiell`; bis auf einen bricht sie ein Beispiel mit Ende am Karfreitag (`…_karfreitag`). In `Bestellung99.einstellung101` (Beseitigbarkeit offen) sind beide Arten am Ergebnis nicht zu unterscheiden, dort bricht nur der Beweis eines allgemeinen Satzes. 10 tauschen in `Lasten200.fristEnde201` und `Unpfaendbar250.erklaerungsfrist251a` (beide `materiell`) gegen `verfahren` und `ungeklaert`. 5 ändern die Länge der Fristen der §§ 54b, 54d und 288 um einen Tag. `tools/mutiere.py --def` für `fristEnde201`, `erklaerungsfrist251a`, `sperre288`, `vorlagefristEnde54` und `aufforderungsfristEnde54b`: 41 Mutanten, 32 gültig, 32 getötet, 9 ungültig.

Zeitabläufe und die offenen Fristen der §§ 377, 400 und 476 (22. Dezember 2026, `-j 1`): 72 Handmutanten, alle getötet; sie tauschen in 15 Definitionen die Art gegen jede der drei anderen und ändern die Länge um eins (in `vergangen71a` nur die Art, die Länge ist dort Eingabe). `tools/mutiere.py --def` für dieselben Definitionen: 67 Mutanten, 52 gültig, 52 getötet, 15 ungültig. Nach dem Review sind die Höchstdauern der §§ 264a, 275a Abs 2 und 277 Abs 3 Z 4 wieder `ungeklaert`; für diese drei neu gelaufen: 15 Handmutanten, alle getötet, und 19 Mutanten des Werkzeugs, 13 gültig, 13 getötet, 6 ungültig.

Zu den materiellen Fristen (Teil b) stehen die Zahlen im Bericht `reviews/2026-12-22-eo-fristen-freie-tage.md`.

## Nicht modelliert

* § 78 Abs 2 (Ausnahmen von der sinngemäßen Anwendung der ZPO) steht in `Kosten74`.
* Postlauf (§ 89 GOG) und Wiedereinsetzung ändern nicht das Ende der Frist, sondern was als rechtzeitig gilt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 78 Abs 1 EO, § 126 Abs 2 ZPO, § 903 ABGB, Art 5 EuFrÜb, OGH 3 Ob 37/91, 3 Ob 60/84, 3 Ob 179/07f | `verfahren_wie_materiell`, `materiell_spaet_ist_verfahren`, `ungeklaert_zwischen`, `ende78_beispiele`

namespace AustrianLawLean.EO.Fristart78

open AustrianLawLean.AVG.Fristen (Tag tagNr maxVerschiebung)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-! ## Arten von Fristen und ihr Ende -/

/-- Die Art einer Frist der EO; sie bestimmt, ob und wie ein Ende an einem freien Tag rückt. -/
inductive Art78 where
  /-- Handlung gegenüber dem Gericht im laufenden Verfahren: § 126 Abs 2 ZPO über § 78 Abs 1 EO. -/
  | verfahren
  /-- Handlung gegenüber anderen, Zahlung an andere als das Gericht, Abholung, oder streitige Einordnung (so die Zahlung an das Gericht nach §§ 201, 235 und 282b): § 903 Satz 3 ABGB mit Art 5 EuFrÜb. -/
  | materiell
  /-- Bloßer Zeitablauf (Sperre, Wartezeit, Mindestabstand): keine Verschiebung; Lesart, siehe Kopf. -/
  | zeitablauf
  /-- Weder Text noch Rechtsprechung sagen, welche Regel gilt: offener Rahmen. -/
  | ungeklaert
  deriving DecidableEq, Repr

/-- **§ 78 Abs 1 EO (Fristende an einem freien Tag):** Das Ende einer Frist der Art `a` im Kalender `k` bei dem rechnerischen Ende `t`. Verfahrensfristen rücken nach § 126 Abs 2 ZPO, materielle nach der Regel des Zivilrechts (`Regel.zivilrecht`, am Karfreitag offen), ein bloßer Zeitablauf rückt nicht; ist die Art ungeklärt, liegt das Ende zwischen keiner Verschiebung und § 126 Abs 2 ZPO (`Bewilligung7.rahmen7`).
    * @key p78/abs1 -/
def ende78 (a : Art78) (k : Fristkalender) (t : Tag) : Ende :=
  match a with
  | .verfahren => Regel.zpo126.ende k t
  | .materiell => Regel.zivilrecht.ende k t
  | .zeitablauf => Fristfunktion.zeitablauf.ende k t
  | .ungeklaert => Bewilligung7.rahmen7 .keine .zpo126 k t

/-! ## Sätze -/

/-- Hilfssatz: Stimmen zwei Tagesmengen vom rechnerischen bis zum verschobenen Ende überein, ist das verschobene Ende dasselbe. -/
theorem verschiebeP_gleich_bis_ende (fr fr' : Tag → Bool) : ∀ (n t : Nat),
    (∀ s, t ≤ s → s ≤ verschiebeP fr n t → fr s = fr' s) → verschiebeP fr n t = verschiebeP fr' n t
  | 0, _, _ => rfl
  | n + 1, t, h => by
    have h0 : fr t = fr' t := h t (Nat.le_refl t) (verschiebeP_nie_frueher fr (n + 1) t)
    cases hf : fr t with
    | false =>
      have hf' : fr' t = false := by rw [← h0]; exact hf
      simp [verschiebeP, hf, hf']
    | true =>
      have hf' : fr' t = true := by rw [← h0]; exact hf
      have ih := verschiebeP_gleich_bis_ende fr fr' n (t + 1) (fun s h1 h2 =>
        h s (Nat.le_of_succ_le h1) (by simpa [verschiebeP, hf] using h2))
      simpa [verschiebeP, hf, hf'] using ih

/-- Hilfssatz: Das Ende einer Verfahrensfrist steht immer fest (die Wertung zum Karfreitag wirkt bei § 126 Abs 2 ZPO nicht). -/
theorem verfahren_fest (k : Fristkalender) (t : Tag) :
    ende78 .verfahren k t = .am (Regel.zpo126.verschiebe k false t) := by
  have hf : Regel.zpo126.frei k true = Regel.zpo126.frei k false := rfl
  simp only [ende78, Regel.ende, Regel.verschiebe, hf]
  cases k.karfreitagNotifiziert <;> simp [Ende.aus]

/-- Hilfssatz: Zählt der Karfreitag, sind nach Art 5 und nach § 126 Abs 2 ZPO dieselben Tage frei (Kalender des ARG, jedes Jahr). -/
theorem frei_art5_ja_wie_zpo126 (w : Wertung) (t : Tag) :
    Regel.art5.frei (argKalender w) true t = Regel.zpo126.frei (argKalender w) false t := by
  simp [Regel.frei, anerkannterFeiertag, argKalender]

/-- **Prozessual oder materiell macht nur am Karfreitag einen Unterschied (Kalender des ARG, jedes Jahr, jede Wertung zum Karfreitag):** Liegt zwischen dem rechnerischen Ende und dem Ende nach § 126 Abs 2 ZPO kein Karfreitag, haben Verfahrensfrist und materielle Frist dasselbe feste Ende. -/
theorem verfahren_wie_materiell (w : Wertung) (t : Tag)
    (h : ∀ s, t ≤ s → s ≤ Regel.zpo126.verschiebe (argKalender w) false t → istKarfreitag s = false) :
    ende78 .materiell (argKalender w) t = ende78 .verfahren (argKalender w) t := by
  have hb : ∀ b, Regel.art5.verschiebe (argKalender w) b t = Regel.zpo126.verschiebe (argKalender w) false t := by
    intro b
    refine (verschiebeP_gleich_bis_ende _ _ maxVerschiebung t (fun s h1 h2 => ?_)).symm
    have hk := h s h1 h2
    rw [← frei_art5_ja_wie_zpo126 w s]
    cases b
    · exact (frei_gleich_ausser_karfreitag .art5 (argKalender w) s hk).symm
    · rfl
  rw [verfahren_fest]
  simp only [ende78, Regel.zivilrecht, Regel.ende, hb]
  cases (argKalender w).karfreitagNotifiziert <;> simp [Ende.aus]

/-- **Der Karfreitag (jedes Jahr, jedes rechnerische Ende):** Gilt der Karfreitag nach dem Übereinkommen als freier Tag oder ist das offen, ist das späteste Ende einer materiellen Frist das Ende der Verfahrensfrist. -/
theorem materiell_spaet_ist_verfahren (w : Wertung) (hw : w ≠ .nein) (t : Tag) :
    .am (ende78 .materiell (argKalender w) t).spaet = ende78 .verfahren (argKalender w) t := by
  have hf : Regel.art5.frei (argKalender w) true = Regel.zpo126.frei (argKalender w) false :=
    funext (frei_art5_ja_wie_zpo126 w)
  have hv : Regel.art5.verschiebe (argKalender w) true t = Regel.zpo126.verschiebe (argKalender w) false t := by
    unfold Regel.verschiebe
    rw [hf]
  rw [verfahren_fest, ← hv]
  cases w
  · rfl
  · exact absurd rfl hw
  · exact congrArg Ende.am (aus_spaet _ _)

/-- **Ein bloßer Zeitablauf rückt nicht (jeder Kalender, jeder Tag)** (*ausgewiesen*): Das Ende ist das rechnerische. -/
theorem zeitablauf_rechnerisch (k : Fristkalender) (t : Tag) : ende78 .zeitablauf k t = .am t := rfl

/-- **Der offene Rahmen (jeder Kalender, jeder Tag):** Ist die Art ungeklärt, reicht das Ende vom rechnerischen Ende (wie beim Zeitablauf) bis zum Ende der Verfahrensfrist. -/
theorem ungeklaert_zwischen (k : Fristkalender) (t : Tag) :
    .am (ende78 .ungeklaert k t).frueh = ende78 .zeitablauf k t ∧
    .am (ende78 .ungeklaert k t).spaet = ende78 .verfahren k t := by
  have hz : Regel.zpo126.ende k t = .am (Regel.zpo126.verschiebe k false t) := verfahren_fest k t
  have hle := verschiebe_nie_frueher .zpo126 k false t
  have hr : ende78 .ungeklaert k t = Ende.aus t (Regel.zpo126.verschiebe k false t) := by
    simp only [ende78, Bewilligung7.rahmen7, ende_keine, hz, Ende.frueh, Ende.spaet, Nat.min_eq_left hle, Nat.max_eq_right hle]
  rw [verfahren_fest, hr, aus_frueh, aus_spaet]
  exact ⟨rfl, rfl⟩

/-- **Alle vier Arten an freien Tagen:** Feiertag Dienstag, 8. Dezember 2026: Verfahrensfrist und materielle Frist enden am 9., der Zeitablauf am 8., ungeklärt offen dazwischen. Samstag, 12. Dezember: am Montag, 14. Dezember. Karfreitag, 3. April 2026: Verfahrensfrist bis Dienstag, 7. April, materielle Frist offen zwischen dem 3. und dem 7. April. Am Mittwoch, 9. Dezember, enden alle vier. -/
theorem ende78_beispiele :
    ende78 .verfahren argKalender (tagNr 2026 12 8) = .am (tagNr 2026 12 9) ∧
    ende78 .materiell argKalender (tagNr 2026 12 8) = .am (tagNr 2026 12 9) ∧
    ende78 .zeitablauf argKalender (tagNr 2026 12 8) = .am (tagNr 2026 12 8) ∧
    ende78 .ungeklaert argKalender (tagNr 2026 12 8) = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    ende78 .verfahren argKalender (tagNr 2026 12 12) = .am (tagNr 2026 12 14) ∧
    ende78 .materiell argKalender (tagNr 2026 12 12) = .am (tagNr 2026 12 14) ∧
    ende78 .verfahren argKalender (tagNr 2026 4 3) = .am (tagNr 2026 4 7) ∧
    ende78 .materiell argKalender (tagNr 2026 4 3) = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    (∀ a ∈ [Art78.verfahren, .materiell, .zeitablauf, .ungeklaert],
      ende78 a argKalender (tagNr 2026 12 9) = .am (tagNr 2026 12 9)) := by decide +kernel

end AustrianLawLean.EO.Fristart78
