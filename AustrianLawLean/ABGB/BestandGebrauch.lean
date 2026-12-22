import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Gebrauch, Anzeige, Aufwand und Haftung des Bestandnehmers (§§ 1097, 1098, 1110, 1111 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), im Fünf u. zwanzigsten Hauptstück: § 1097 (`NOR12018826`), § 1098 (`NOR12018827`), § 1110 (`NOR12018839`), § 1111 (`NOR12018840`). Die Erhaltungspflicht und die Zinsbefreiung (§ 1096) und die Rückstellung (§ 1109) stehen in `MRG.Mietvertrag`; zum Begriff des Bestandvertrags siehe `ABGB.Bestandvertrag`, zum Zins `ABGB.BestandZins`, zur Geschäftsführung ohne Auftrag (§§ 1036, 1037) siehe `ABGB.Schadenersatz` nicht; sie ist nicht modelliert.

Zitate:
* **§ 1097 ABGB:** „Werden Ausbesserungen nötig, welche dem Bestandgeber obliegen, so ist der Bestandnehmer bei sonstigem Schadenersatz verpflichtet, dem Bestandgeber ohne Verzug Anzeige zu machen. Der Bestandnehmer wird als ein Geschäftsführer ohne Auftrag betrachtet, wenn er auf das Bestandstück einen dem Bestandgeber obliegenden Aufwand (§ 1036) oder einen nützlichen Aufwand (§ 1037) gemacht hat; er muß aber den Ersatz längstens binnen sechs Monaten nach Zurückstellung des Bestandstückes gerichtlich fordern, sonst ist die Klage erloschen.“
* **§ 1098 ABGB:** „Mieter und Pächter sind berechtiget, die Miet- und Pachtstücke dem Vertrage gemäß durch die bestimmte Zeit zu gebrauchen und zu benützen, oder auch in Afterbestand zu geben, wenn es ohne Nachteil des Eigentümers geschehen kann und im Vertrage nicht ausdrücklich untersagt worden ist.“
* **§ 1110 ABGB:** „Wenn bey dem Bestandvertrage kein Inventarium errichtet worden ist; so tritt die nähmliche Vermuthung, wie bey der Fruchtnießung (§. 518) ein.“
* **§ 1111 ABGB:** „Wird das Mieth- oder Pachtstück beschädiget, oder durch Mißbrauch abgenützt; so haften Miether und Pächter sowohl für ihr eigenes, als des Afterbestandnehmers Verschulden, nicht aber für den Zufall. Doch muß der Bestandgeber den Ersatz aus dieser Haftung längstens binnen Einem Jahre nach Zurückstellung des Bestandstückes gerichtlich fordern; sonst ist das Recht erloschen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz und mit Text: `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`, je Norm die ersten zehn Treffer gelesen. Trefferzahlen: § 1097: 101, § 1098: 270, § 1110: 1 (gelesen), § 1111: 65. Nicht abgefragt: alle übrigen Treffer (bei § 1098 die große Mehrheit), VwGH und VfGH.
* **§ 1097, OGH RS0020583** (`ECLI:AT:OGH0002:1985:RS0020583`, 4 Entscheidungen, zuletzt 2025): »Die im § 1097 ABGB normierte Pflicht des Bestandnehmers, dem Bestandgeber obliegende Reparaturen diesem unverzüglich anzuzeigen, soll diesen lediglich in die Lage versetzen, seiner Instandhaltungspflicht nachzukommen; hat er, auf welche Weise immer, ohnehin davon erfahren, so ist diese Verpflichtung gegenstandslos. Die Verletzung dieser Obliegenheit durch den Bestandnehmer kann (bis zur Nachholung oder sonstigen Kenntnis des Bestandgebers) zum Ausschluß der Zinsbefreiung nach § 1096 ABGB bzw des Rücktrittsrechtes nach § 1117 ABGB führen, jedenfalls aber schadenersatzpflichtig machen.« **RS0020459** (`ECLI:AT:OGH0002:1983:RS0020459`, 5 Entscheidungen, zuletzt 2025): § 1097 sei abdingbar; deshalb könne vereinbart werden, dass der Bestandnehmer die Sache erst auf seine Kosten brauchbar zu machen hat. **RS0020595** (`ECLI:AT:OGH0002:1983:RS0020595`, 11 Entscheidungen, zuletzt 2025): Ein Verzicht auf den Ersatz von Aufwendungen sei, soweit nicht § 10 MRG anzuwenden ist, grundsätzlich auch im Vorhinein zulässig. **RS0114740** (`ECLI:AT:OGH0002:1999:RS0114740`, 6 Entscheidungen, zuletzt 2025): Der Ersatzanspruch für notwendige Aufwendungen (§ 1036) sei gegen den im Zeitpunkt der Aufwendung geltenden Vermieter geltend zu machen, der für nützlichen Aufwand (§ 1037) gegen den im Zeitpunkt der Rückstellung. **RS0020480** (`ECLI:AT:OGH0002:1990:RS0020480`, 13 Entscheidungen, zuletzt 2025): Die spezielle Regelung des § 1097 beziehungsweise des § 10 MRG schließe bereicherungsrechtliche Grundsätze aus. **RS0020474**, **RS0021155**, **RS0124630**, **RS0009928** (Wegnahmerecht): nicht modelliert.
* **§ 1111, OGH RS0020683** (`ECLI:AT:OGH0002:1983:RS0020683`, 11 Entscheidungen, zuletzt 2026): Der Bestandnehmer haftet bei Beschädigungen »nicht nur für sein eigenes Verschulden, sondern auch für das Verschulden seiner Erfüllungsgehilfen«; die Literatur schließe darin namentlich Familienangehörige, Personal, Gäste und Handwerker ein. **RS0020483** (`ECLI:AT:OGH0002:1983:RS0020483`, 33 Entscheidungen, zuletzt 2025, bei § 1097 gelesen): Im Hinblick auf den Gesetzeswortlaut „sonst ist das Recht erloschen“ handle es sich bei der Frist des § 1111 um eine Präklusivfrist. **RS0020748** (`ECLI:AT:OGH0002:1983:RS0020748`, 27 Entscheidungen, zuletzt 2025): »Auch eine Präklusivfrist wie die des § 1111 ABGB kann durch Vergleichsverhandlungen verlängert werden; bei Zuwarten mit der Klagsführung nach endgültigem Scheitern der Vergleichsverhandlungen um mehr als drei Monate ist jedoch Rechtsverlust bereits eingetreten.« **RS0020733** (`ECLI:AT:OGH0002:1983:RS0020733`, 16 Entscheidungen, zuletzt 2025): § 1111 bezwecke die möglichst rasche Klärung; bei objektiv erkennbaren Schäden sei § 1489 auf die Frist des § 1111 nicht anzuwenden. **RS0020755** (`ECLI:AT:OGH0002:1983:RS0020755`, 6 Entscheidungen, zuletzt 2025): Die Befristung gelte nicht für die Rückstellung der Bestandsache selbst oder von Inventargegenständen. **RS0020773** (`ECLI:AT:OGH0002:1983:RS0020773`, 3 Entscheidungen, zuletzt 2025): Die Jahresfrist gelte auch für eine vertraglich vereinbarte, verschärfte Haftung und für normale Abnützung. **RS0020800** (`ECLI:AT:OGH0002:1983:RS0020800`, 8 Entscheidungen, zuletzt 2025): § 1109 regle nur Zeitpunkt und Inhalt der Rückgabepflicht, § 1111 die Haftung für die Beschädigung. **RS0020652** (`ECLI:AT:OGH0002:1983:RS0020652`, 9 Entscheidungen, zuletzt 2025): Den Mieter treffe nach § 1298 die Beweislast hinsichtlich des Entschuldungsbeweises. **RS0110891**, **RS0036961**, **RS0020675**: Umbauten, Kleingartengesetz, allgemein; nicht modelliert.
* **§ 1098, OGH RS0010367** (`ECLI:AT:OGH0002:1954:RS0010367`, 11 Entscheidungen, zuletzt 2026): Der Hauptbestandgeber könne bei vertragswidriger Unterbestandgabe nicht gegen den Unterbestandnehmer mit der Räumungsklage vorgehen, sondern müsse sich an den Hauptbestandnehmer halten. **RS0062380** (`ECLI:AT:OGH0002:1953:RS0062380`, 23 Entscheidungen, zuletzt 2025): Durch die Beendigung der Hauptmiete ende auch die Untermiete. **RS0020707** (`ECLI:AT:OGH0002:1983:RS0020707`, 15 Entscheidungen, zuletzt 2024): Das Gebrauchsrecht berechtige auch zu baulichen Veränderungen, wenn die Substanz nicht verletzt wird, sie nicht erheblich sind und leicht beseitigt werden können. **RS0020522** (`ECLI:AT:OGH0002:1983:RS0020522`, 10 Entscheidungen, zuletzt 2025): Wird ein Bestandobjekt nur zu Wohnzwecken in Bestand gegeben, dürfe der Bestandnehmer darin kein Gewerbe ausüben. **RS0126573** (Tierhaltungsverbot, § 879 Abs 3), **RS0020922** (Mitbenützung von Zubehör), **RS0011878**, **RS0020936**, **RS0038223**, **RS0020673**: nicht modelliert.
* **§ 1110, OGH RS0104117** (`ECLI:AT:OGH0002:1950:RS0104117`, 1 Entscheidung, 1950): Betrifft in erster Linie das Nationalsozialistengesetz; sagt unter anderem, der Pächter könne bei Räumung des Grundstücks die von ihm gepflanzten Bäume und Sträucher entfernen, soweit dies ohne Schädigung des Grundes möglich ist. Nicht modelliert.

## Spannungen

### § 1097: Die Anzeigepflicht entfällt, wenn der Bestandgeber ohnehin Kenntnis hat
**Art:** Einschränkung

**Wortlaut:** § 1097 „Werden Ausbesserungen nötig, welche dem Bestandgeber obliegen, so ist der Bestandnehmer bei sonstigem Schadenersatz verpflichtet, dem Bestandgeber ohne Verzug Anzeige zu machen.“ (`NOR12018826`)

**Rechtsprechung:** OGH RS0020583: Die Pflicht solle den Bestandgeber nur in die Lage versetzen, seiner Instandhaltungspflicht nachzukommen; »hat er, auf welche Weise immer, ohnehin davon erfahren, so ist diese Verpflichtung gegenstandslos«.

**Modell:** Zwei Lesarten (`LesartAnzeige`, `anzeigepflicht1097`): Nach dem Wortlaut besteht die Pflicht, wenn die Ausbesserung dem Bestandgeber obliegt; nach der Rechtsprechung nur, wenn der Bestandgeber nicht ohnehin Kenntnis hat. Sie weichen nur ab, wenn die Ausbesserung dem Bestandgeber obliegt, nicht angezeigt wurde und er Kenntnis hat (`lesarten_anzeige_weichen_nur_ab`).

### § 1111: Haftung auch für Erfüllungsgehilfen
**Art:** Ergänzung

**Wortlaut:** § 1111 „… so haften Miether und Pächter sowohl für ihr eigenes, als des Afterbestandnehmers Verschulden, nicht aber für den Zufall.“ (`NOR12018840`)

**Rechtsprechung:** OGH RS0020683: Der Bestandnehmer hafte »nicht nur für sein eigenes Verschulden, sondern auch für das Verschulden seiner Erfüllungsgehilfen«.

**Modell:** Zwei Lesarten (`LesartHaftung`, `haftung1111`): Nach dem Wortlaut haftet der Bestandnehmer für eigenes Verschulden und das des Afterbestandnehmers; nach der Rechtsprechung auch für das seiner Erfüllungsgehilfen. Sie weichen nur ab, wenn weder eigenes noch fremdes Verschulden des Afterbestandnehmers feststeht und das der Erfüllungsgehilfen nicht verneint ist (`lesarten_haftung_weichen_nur_ab`).

### § 1111: Die Jahresfrist kann durch Vergleichsverhandlungen verlängert werden
**Art:** Einschränkung

**Wortlaut:** § 1111 „Doch muß der Bestandgeber den Ersatz aus dieser Haftung längstens binnen Einem Jahre nach Zurückstellung des Bestandstückes gerichtlich fordern; sonst ist das Recht erloschen.“ (`NOR12018840`)

**Rechtsprechung:** OGH RS0020748: »Auch eine Präklusivfrist wie die des § 1111 ABGB kann durch Vergleichsverhandlungen verlängert werden; bei Zuwarten mit der Klagsführung nach endgültigem Scheitern der Vergleichsverhandlungen um mehr als drei Monate ist jedoch Rechtsverlust bereits eingetreten.«

**Modell:** Zwei Lesarten (`LesartFrist`, `fristende1111`): Nach dem Wortlaut endet die Frist ein Jahr nach der Zurückstellung; nach der Rechtsprechung verlängert sie sich, wenn Vergleichsverhandlungen endgültig gescheitert sind, bis drei Monate nach dem Scheitern (Annahme 6: Das Modell liest „mehr als drei Monate“ als Obergrenze der Verlängerung). Die Lesarten weichen nur ab, wenn die Verhandlungen später als neun Monate nach der Zurückstellung scheitern (`lesarten_frist_weichen_ab`, `verhandlungen_verlaengern_nie_verkuerzen`).

**Wortlautfragen** (nicht als Spannung geführt, weil Wortlaut und Rechtsprechung nicht belegt auseinandergehen):
* § 1097 sagt, der Bestandnehmer sei „bei sonstigem Schadenersatz“ zur Anzeige „ohne Verzug“ verpflichtet. Ob ein Schaden und ein Verschulden dazu gehören, sagt der Wortlaut nicht; RS0020583 spricht von „schadenersatzpflichtig“. Das Modell führt nur die Verletzung der Anzeigepflicht (`anzeigepflicht1097`), nicht den Schaden.
* § 1097 Satz 2 lässt die Klage innerhalb von sechs Monaten nach der „Zurückstellung“ erheben; das Modell zählt die Monatsfrist nach § 902 Abs 2 ABGB (Annahme 3). Ob die Sechsmonatsfrist des § 1097 eine Präklusivfrist wie die des § 1111 ist, sagt der gelesene Rechtssatz RS0020483 nicht; der Wortlaut „sonst ist die Klage erloschen“ ist ähnlich.
* § 1098 nennt den „Nachteil des Eigentümers“; der Untervermieter ist nicht immer Eigentümer. Das Modell nimmt den Nachteil als Wertung und Eingabe (Annahme 2).
* § 1098 gestattet den Gebrauch „dem Vertrage gemäß durch die bestimmte Zeit“; ob der Gebrauch vertragsgemäß ist, ist eine Wertung (`gebrauchsrecht1098`).
* § 1111 nennt „Miether und Pächter“ und „Bestandgeber“; das Modell verwendet beides gleich.

## Befunde

* **§ 1097: Ohne Anzeige der dem Bestandgeber obliegenden Ausbesserung ist der Bestandnehmer nach dem Wortlaut ersatzpflichtig; der Aufwand (§ 1036, § 1037) macht ihn zum Geschäftsführer ohne Auftrag, aber nur, wenn er binnen sechs Monaten nach der Zurückstellung klagt (`anzeigepflicht_ohne_anzeige`, `gf_aufwand`, `ersatzklage_am_letzten_tag`, `ersatzklage_zu_spaet`, `frist1097_beispiele`).**
* **§ 1098: Der Bestandnehmer darf in Afterbestand geben, wenn das ohne Nachteil des Eigentümers geschehen kann und nicht ausdrücklich untersagt ist (`afterbestand_gdw`, `afterbestand_untersagt`, `afterbestand_nachteil`).**
* **§ 1111: Der Bestandnehmer haftet für eigenes und des Afterbestandnehmers Verschulden, nicht für den Zufall; der Bestandgeber muss binnen eines Jahres nach der Zurückstellung klagen (`zufall_keine_haftung`, `eigenes_verschulden_haftet`, `ersatzklage1111_am_letzten_tag`, `frist1111_beispiele`).**
* **Spannungen:** `lesarten_anzeige_weichen_nur_ab`, `lesarten_haftung_weichen_nur_ab`, `lesarten_frist_weichen_ab`.

**Annahmen:** (1) Beträge kommen nicht vor; Tage sind gültige Kalendertage. (2) Ob die Ausbesserung dem Bestandgeber obliegt, ob der Bestandgeber Kenntnis hat, ob der Gebrauch vertragsgemäß ist, ob ein Nachteil des Eigentümers besteht, ob Verschulden vorliegt und ob die Anzeige ohne Verzug erfolgte, sind Tatsachen oder Wertungen und Eingaben; Wertungen sind `ja`, `nein`, `offen`. (3) Die Sechsmonatsfrist des § 1097 endet nach § 902 Abs 2 ABGB am entsprechenden Tag des sechsten Folgemonats (fehlt er, am Monatsletzten); die Jahresfrist des § 1111 am gleichnamigen Tag des Folgejahres (der 29. Februar wird zum 28. Februar). Der letzte Tag gehört noch zur Frist („längstens binnen“). Ein Fristablauf an einem Samstag, Sonntag oder Feiertag ist nicht modelliert (siehe `Grundlagen.Fristende`). (4) `nein` einer Wertung zu einem Satz heißt nur, dass die Vorschrift die Rechtsfolge nicht anordnet. (5) Die Vorschrift des § 1110 (Vermutung wie bei der Fruchtnießung, § 518) ist nur zitiert. (6) Die Verlängerung nach RS0020748 bis zum Ablauf von drei Monaten nach dem endgültigen Scheitern der Verhandlungen ist die Lesart des Modells; der Rechtssatz sagt nur, dass nach mehr als drei Monaten Zuwarten der Rechtsverlust eingetreten ist.

## Nicht modelliert

* § 1097: Die Voraussetzungen der Geschäftsführung ohne Auftrag im Einzelnen (§§ 1036, 1037; RS0114740 zur Passivlegitimation), der Verzicht auf den Ersatz (RS0020595, RS0021155), die Abdingbarkeit (RS0020459), das Wegnahmerecht (RS0009928), die Wirkungen der unterlassenen Anzeige auf Zinsbefreiung und Rücktritt (RS0020583).
* § 1098: Die Unterbestandgabe im Einzelnen (RS0010367, RS0062380), bauliche Veränderungen (RS0020707), die Nutzung nach dem Vertragszweck (RS0020522), formularmäßige Verbote (RS0126573) und die Mitbenützung von Zubehör (RS0020922).
* § 1110: Die Vermutung bei fehlendem Inventar; sie verweist auf § 518 ABGB (Fruchtnießung) und ist nicht modelliert.
* § 1111: Der Beweis des Verschuldens und die Beweislast (§ 1298; RS0020652), die Abgrenzung der normalen Abnützung (RS0020773), die Rückstellung selbst (RS0020755, RS0020800), die Anwendung der Verjährungsregeln (RS0020733).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1097, 1098, 1110, 1111 ABGB, OGH RS0020583, RS0020683, RS0020748 | `klage_am_letzten_tag`, `klage_zu_spaet`, `ohne_klage_frist`, `anzeigepflicht_ohne_anzeige`, `anzeige_erfuellt_oder_nicht_verlangt`

namespace AustrianLawLean.ABGB.BestandGebrauch

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Klage innerhalb einer Frist -/

/-- Stand einer Ersatzklage, die binnen einer Frist erhoben werden muss. -/
inductive Klage where
  /-- Rechtzeitig erhoben. -/
  | gewahrt
  /-- Die Frist läuft noch. -/
  | frist
  /-- Die Klage ist erloschen. -/
  | erloschen
  deriving DecidableEq, Repr

/-- Stand der Klage: erhoben am (falls geschehen) spätestens am letzten Tag der Frist (`ende`): gewahrt, sonst erloschen; nicht erhoben: bis zum letzten Tag noch Frist, danach erloschen (Annahme 3). -/
def klageStand (ende stichtag : Datum) (geklagtAm : Option Datum) : Klage :=
  match geklagtAm with
  | some g => if Datum.le g ende then .gewahrt else .erloschen
  | none => if Datum.le stichtag ende then .frist else .erloschen

/-- **Befund (Fristlogik der §§ 1097, 1111):** Wird am letzten Tag der Frist geklagt, ist die Klage gewahrt. -/
theorem klage_am_letzten_tag (e s : Datum) : klageStand e s (some e) = .gewahrt := by
  simp [klageStand, Datum.le]

/-- **Befund (Fristlogik der §§ 1097, 1111):** Wird erst nach dem letzten Tag geklagt, ist die Klage erloschen. -/
theorem klage_zu_spaet (e s g : Datum) (h : Datum.lt e g = true) : klageStand e s (some g) = .erloschen := by
  have h' : Datum.le g e = false := Datum.le_eq_false_of_lt g _ h
  simp [klageStand, h']

/-- **Befund (Fristlogik der §§ 1097, 1111):** Ohne Klage ist das Recht nach dem letzten Tag erloschen, bis dahin läuft die Frist. -/
theorem ohne_klage_frist (e s : Datum) :
    klageStand e s none = (if Datum.le s e then .frist else .erloschen) := by
  simp [klageStand]

/-! ## Anzeigepflicht und Aufwand des Bestandnehmers (§ 1097) -/

/-- Lesart zu § 1097 Satz 1: Wortlaut oder mit RS0020583 (keine Pflicht bei Kenntnis des Bestandgebers). -/
inductive LesartAnzeige where
  /-- Die Pflicht besteht, wenn die Ausbesserung dem Bestandgeber obliegt. -/
  | wortlaut
  /-- Die Pflicht ist gegenstandslos, wenn der Bestandgeber ohnehin Kenntnis hat. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 1097 Satz 1: Hat der Bestandnehmer die ihm bekannte, dem Bestandgeber obliegende Ausbesserung nicht ohne Verzug angezeigt, ist er ersatzpflichtig. Ergebnis `ja`: Die Anzeigepflicht ist verletzt (Ersatz dem Grunde nach, Annahme 2); `nein`: nicht verletzt; `offen`: nicht entschieden. Eingaben: Die Ausbesserung obliegt dem Bestandgeber, der Bestandgeber hat ohnehin Kenntnis, der Bestandnehmer hat ohne Verzug angezeigt. -/
def anzeigepflicht1097 (l : LesartAnzeige) (obliegt kenntnis : Bool) (angezeigtOhneVerzug : Wertung) : Wertung :=
  let pflicht : Bool :=
    match l with
    | .wortlaut => obliegt
    | .rechtsprechung => obliegt && !kenntnis
  (Wertung.ofBool pflicht).und angezeigtOhneVerzug.nicht

/-- **Befund (§ 1097 Satz 1):** Obliegt die Ausbesserung dem Bestandgeber und wurde nicht angezeigt, ist die Anzeigepflicht nach dem Wortlaut verletzt. -/
theorem anzeigepflicht_ohne_anzeige (k : Bool) : anzeigepflicht1097 .wortlaut true k .nein = .ja := by
  cases k <;> decide

/-- **Befund (§ 1097 Satz 1):** Wurde ohne Verzug angezeigt, ist die Pflicht nicht verletzt; obliegt die Ausbesserung dem Bestandnehmer, trifft § 1097 ihn nicht. -/
theorem anzeige_erfuellt_oder_nicht_verlangt (l : LesartAnzeige) (k : Bool) :
    anzeigepflicht1097 l true k .ja = .nein ∧ anzeigepflicht1097 l false k .nein = .nein := by
  cases l <;> cases k <;> decide

/-- **Befund (Spannung zu § 1097):** Die Lesarten weichen nur ab, wenn die Ausbesserung dem Bestandgeber obliegt, der Bestandgeber Kenntnis hat und nicht feststeht, dass angezeigt wurde. -/
theorem lesarten_anzeige_weichen_nur_ab (o k : Bool) (a : Wertung)
    (h : anzeigepflicht1097 .wortlaut o k a ≠ anzeigepflicht1097 .rechtsprechung o k a) :
    o = true ∧ k = true ∧ a ≠ .ja := by
  cases o <;> cases k <;> cases a <;> simp_all [anzeigepflicht1097, Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- Art des Aufwands des Bestandnehmers auf das Bestandstück. -/
inductive Aufwandsart where
  /-- Ein dem Bestandgeber obliegender Aufwand (§ 1036). -/
  | obliegtBestandgeber
  /-- Ein nützlicher Aufwand (§ 1037). -/
  | nuetzlich
  /-- Ein sonstiger Aufwand. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 1097 Satz 2: Der Bestandnehmer wird als Geschäftsführer ohne Auftrag betrachtet, wenn er einen dem Bestandgeber obliegenden oder einen nützlichen Aufwand gemacht hat; für sonstigen Aufwand trifft § 1097 keine Aussage. -/
def geschaeftsfuehrer1097 (a : Aufwandsart) : Bool :=
  match a with
  | .obliegtBestandgeber => true
  | .nuetzlich => true
  | .sonstiger => false

/-- **Befund (§ 1097 Satz 2):** Der Aufwand nach § 1036 und § 1037 macht den Bestandnehmer zum Geschäftsführer ohne Auftrag, der sonstige nicht. -/
theorem gf_aufwand :
    geschaeftsfuehrer1097 .obliegtBestandgeber = true ∧ geschaeftsfuehrer1097 .nuetzlich = true ∧ geschaeftsfuehrer1097 .sonstiger = false := by
  decide

/-- Letzter Tag der Klagefrist nach § 1097 Satz 2: sechs Monate nach der Zurückstellung (§ 902 Abs 2 ABGB). -/
def fristende1097 (rueckstellung : Datum) : Datum := Datum.plusMonate rueckstellung 6

/-- **Befund (§ 1097 Satz 2):** Wird am letzten Tag der Sechsmonatsfrist geklagt, ist der Ersatzanspruch gewahrt. -/
theorem ersatzklage_am_letzten_tag (r s : Datum) : klageStand (fristende1097 r) s (some (fristende1097 r)) = .gewahrt := by
  simp [fristende1097, klageStand, Datum.le]

/-- **Befund (§ 1097 Satz 2):** Wird erst nach der Sechsmonatsfrist geklagt, ist die Klage erloschen. -/
theorem ersatzklage_zu_spaet (r s g : Datum) (h : Datum.lt (fristende1097 r) g = true) :
    klageStand (fristende1097 r) s (some g) = .erloschen := by
  have h' : Datum.le g (fristende1097 r) = false := Datum.le_eq_false_of_lt g _ h
  simp [klageStand, h']

/-- Beispiele (Grenzen): Zurückstellung am 1. 3. 2027: Ende der Frist am 1. 9. 2027, Klage am 1. 9. gewahrt, am 2. 9. erloschen; Zurückstellung am 31. 8. 2027: Ende am 28. 2. 2028 (Klemmregel). -/
theorem frist1097_beispiele :
    fristende1097 ⟨2027, 3, 1⟩ = ⟨2027, 9, 1⟩ ∧ klageStand ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ (some ⟨2027, 9, 1⟩) = .gewahrt ∧
    klageStand ⟨2027, 9, 1⟩ ⟨2027, 9, 2⟩ (some ⟨2027, 9, 2⟩) = .erloschen ∧ fristende1097 ⟨2027, 8, 31⟩ = ⟨2028, 2, 29⟩ := by
  decide +kernel

/-! ## Gebrauch und Afterbestand (§ 1098) -/

/-- § 1098: Mieter und Pächter dürfen die Sache dem Vertrag gemäß durch die bestimmte Zeit gebrauchen. Ergebnis `ja`: berechtigt (vertragsgemäßer Gebrauch innerhalb der Bestandzeit); `nein`: § 1098 gibt dieses Recht nicht. -/
def gebrauchsrecht1098 (vertragsgemaess : Wertung) (innerhalbBestandzeit : Bool) : Wertung :=
  vertragsgemaess.und (Wertung.ofBool innerhalbBestandzeit)

/-- § 1098: Mieter und Pächter dürfen die Sache in Afterbestand geben, wenn es ohne Nachteil des Eigentümers geschehen kann und im Vertrag nicht ausdrücklich untersagt worden ist. `nein` heißt nur: § 1098 gibt dieses Recht nicht. -/
def afterbestand1098 (nachteil : Wertung) (ausdruecklichUntersagt : Bool) : Wertung :=
  nachteil.nicht.und (Wertung.ofBool (!ausdruecklichUntersagt))

/-- **Befund (§ 1098):** Das Recht zum Afterbestand besteht feststehend genau dann, wenn feststeht, dass kein Nachteil entsteht, und der Vertrag es nicht ausdrücklich untersagt. -/
theorem afterbestand_gdw (n : Wertung) (u : Bool) : afterbestand1098 n u = .ja ↔ n = .nein ∧ u = false := by
  cases n <;> cases u <;> decide

/-- **Befund (§ 1098):** Ein ausdrückliches Verbot im Vertrag schließt das Recht zum Afterbestand aus, gleich wie die Nachteilsfrage steht. -/
theorem afterbestand_untersagt (n : Wertung) : afterbestand1098 n true = .nein := by
  cases n <;> decide

/-- **Befund (§ 1098):** Steht ein Nachteil des Eigentümers fest, besteht das Recht nicht; ist er offen, bleibt es offen, wenn nichts untersagt ist. -/
theorem afterbestand_nachteil : afterbestand1098 .ja false = .nein ∧ afterbestand1098 .offen false = .offen := by decide

/-- Beispiel (Nicht-Leerheit): Gebrauch vertragsgemäß innerhalb der Zeit: berechtigt; außerhalb: nein. -/
theorem gebrauch_beispiel : gebrauchsrecht1098 .ja true = .ja ∧ gebrauchsrecht1098 .ja false = .nein := by decide

/-! ## Haftung und Klagefrist (§ 1111) -/

/-- Lesart zu § 1111: Wortlaut (eigenes und des Afterbestandnehmers Verschulden) oder mit RS0020683 (auch Erfüllungsgehilfen). -/
inductive LesartHaftung where
  /-- Eigenes Verschulden und das des Afterbestandnehmers. -/
  | wortlaut
  /-- Zusätzlich das Verschulden der Erfüllungsgehilfen. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 1111 Satz 1: Haften Mieter und Pächter für die Beschädigung oder den Missbrauch? Ergebnis `ja`: Haftung wegen Verschuldens; `nein`: § 1111 begründet keine Haftung (insbesondere nicht für den Zufall). Eingaben: eigenes Verschulden, Verschulden des Afterbestandnehmers, Verschulden von Erfüllungsgehilfen. -/
def haftung1111 (l : LesartHaftung) (eigenes after gehilfen : Wertung) : Wertung :=
  match l with
  | .wortlaut => eigenes.oder after
  | .rechtsprechung => (eigenes.oder after).oder gehilfen

/-- **Befund (§ 1111 Satz 1):** Beim Zufall, wenn also niemand schuldhaft gehandelt hat, haftet der Bestandnehmer nicht. -/
theorem zufall_keine_haftung (l : LesartHaftung) : haftung1111 l .nein .nein .nein = .nein := by
  cases l <;> decide

/-- **Befund (§ 1111 Satz 1):** Bei eigenem Verschulden haftet der Bestandnehmer, gleich wie die übrigen Wertungen ausfallen. -/
theorem eigenes_verschulden_haftet (l : LesartHaftung) (a g : Wertung) : haftung1111 l .ja a g = .ja := by
  cases l <;> cases a <;> cases g <;> decide

/-- **Befund (Spannung zu § 1111):** Die Lesarten weichen nur ab, wenn weder eigenes noch das Verschulden des Afterbestandnehmers feststeht und das der Erfüllungsgehilfen nicht verneint ist. -/
theorem lesarten_haftung_weichen_nur_ab (e a g : Wertung)
    (h : haftung1111 .wortlaut e a g ≠ haftung1111 .rechtsprechung e a g) :
    e ≠ .ja ∧ a ≠ .ja ∧ g ≠ .nein := by
  cases e <;> cases a <;> cases g <;> simp_all [haftung1111, Wertung.oder]

/-- Beispiel (Nicht-Leerheit): Ein Handwerker des Mieters beschädigt das Mietstück schuldhaft; Mieter und Afterbestandnehmer trifft kein Verschulden: nach dem Wortlaut keine Haftung, nach der Rechtsprechung Haftung. -/
theorem haftung_beispiel : haftung1111 .wortlaut .nein .nein .ja = .nein ∧ haftung1111 .rechtsprechung .nein .nein .ja = .ja := by
  decide

/-- Lesart zur Klagefrist des § 1111: Wortlaut (ein Jahr) oder mit Vergleichsverhandlungen (RS0020748). -/
inductive LesartFrist where
  /-- Ein Jahr nach der Zurückstellung. -/
  | wortlaut
  /-- Verlängerung bis drei Monate nach dem endgültigen Scheitern von Vergleichsverhandlungen (Annahme 6). -/
  | vergleichsverhandlungen
  deriving DecidableEq, Repr

/-- Letzter Tag der Klagefrist nach § 1111 Satz 2: ein Jahr nach der Zurückstellung; nach der Rechtsprechung (Lesart) bis drei Monate nach dem endgültigen Scheitern von Vergleichsverhandlungen, wenn das später ist. `gescheitertAm`: Tag des endgültigen Scheiterns, falls Vergleichsverhandlungen stattfanden. -/
def fristende1111 (l : LesartFrist) (rueckstellung : Datum) (gescheitertAm : Option Datum) : Datum :=
  let ende := Datum.plusJahre rueckstellung 1
  match l, gescheitertAm with
  | .vergleichsverhandlungen, some g => if Datum.le ende (Datum.plusMonate g 3) then Datum.plusMonate g 3 else ende
  | _, _ => ende

/-- **Befund (§ 1111 Satz 2):** Wird am letzten Tag der Jahresfrist geklagt (ohne Vergleichsverhandlungen), ist der Ersatzanspruch gewahrt. -/
theorem ersatzklage1111_am_letzten_tag (r s : Datum) :
    klageStand (fristende1111 .wortlaut r none) s (some (Datum.plusJahre r 1)) = .gewahrt := by
  simp [fristende1111, klageStand, Datum.le]

/-- **Befund (Spannung zu § 1111):** Vergleichsverhandlungen verkürzen die Frist nie; sie verlängern sie höchstens. -/
theorem verhandlungen_verlaengern_nie_verkuerzen (r : Datum) (g : Option Datum) :
    Datum.le (fristende1111 .wortlaut r g) (fristende1111 .vergleichsverhandlungen r g) = true := by
  cases g with
  | none => simp [fristende1111, Datum.le]
  | some g' =>
    simp only [fristende1111]
    split
    · assumption
    · simp [Datum.le]

/-- **Befund (Spannung zu § 1111):** Scheitern die Verhandlungen spät genug, endet die Frist nach der Rechtsprechung später als nach dem Wortlaut; ohne Verhandlungen sind die Lesarten gleich. -/
theorem lesarten_frist_weichen_ab :
    fristende1111 .wortlaut ⟨2027, 3, 1⟩ (some ⟨2028, 2, 15⟩) ≠ fristende1111 .vergleichsverhandlungen ⟨2027, 3, 1⟩ (some ⟨2028, 2, 15⟩) ∧
    fristende1111 .wortlaut ⟨2027, 3, 1⟩ none = fristende1111 .vergleichsverhandlungen ⟨2027, 3, 1⟩ none := by
  decide +kernel

/-- Beispiele (Grenzen): Zurückstellung am 1. 3. 2027, Ende nach dem Wortlaut am 1. 3. 2028. Scheitern die Vergleichsverhandlungen am 15. 2. 2028, endet die Frist nach der Rechtsprechung am 15. 5. 2028: Klage am 15. 5. 2028 gewahrt, am 16. 5. 2028 erloschen; nach dem Wortlaut wäre schon die Klage am 2. 3. 2028 zu spät. -/
theorem frist1111_beispiele :
    fristende1111 .wortlaut ⟨2027, 3, 1⟩ none = ⟨2028, 3, 1⟩ ∧
    klageStand (fristende1111 .vergleichsverhandlungen ⟨2027, 3, 1⟩ (some ⟨2028, 2, 15⟩)) ⟨2028, 5, 20⟩ (some ⟨2028, 5, 15⟩) = .gewahrt ∧
    klageStand (fristende1111 .vergleichsverhandlungen ⟨2027, 3, 1⟩ (some ⟨2028, 2, 15⟩)) ⟨2028, 5, 20⟩ (some ⟨2028, 5, 16⟩) = .erloschen ∧
    klageStand (fristende1111 .wortlaut ⟨2027, 3, 1⟩ (some ⟨2028, 2, 15⟩)) ⟨2028, 5, 20⟩ (some ⟨2028, 3, 2⟩) = .erloschen := by
  decide +kernel

end AustrianLawLean.ABGB.BestandGebrauch
