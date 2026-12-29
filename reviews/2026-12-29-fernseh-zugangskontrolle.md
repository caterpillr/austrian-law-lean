# Semantische Gegenprüfung: FernsehExklG und ZugKG (29. 12. 2026)

## 1. Ergebnis

Zahlen und Ungleichungsrichtungen stimmen (70 vH, 24 Stunden, 90 Sekunden, 36 000 bis 58 000 Euro, 24 Monate, 360 Tagessätze, 15 000 Euro), aber mehrere Funktionen und Antworten übergehen Voraussetzungen des Textes und liefern dadurch falsche „ja“ oder „nein“.

## 2. Befunde

### Zugangskontrollgesetz (`AustrianLawLean/ZugKG/Zugangskontrolle.lean`)

- **Z1, Klasse 1, `strafbarNachSec10`, `Tat` (§ 10 Abs 2):** Der Text verlangt bei „erwirbt oder innehat“ den Vorsatz des Inverkehrbringens oder der Zugangsverschaffung an andere. Dafür gibt es keine Eingabe (der Docstring von `Tat` nennt ihn nur), gewerbsmäßiges Innehaben ohne diesen Vorsatz ergibt `ja`. Der Konstruktor `beteiligung` steht für Abs 2, der keine Beteiligung regelt.
- **Z2, Klasse 1, `strafbarNachSec10` (§ 10 Abs 3):** `.privat` mit `ausschliesslichPrivat = false` gibt `gewerbsmaessig` zurück, das Beispiel legt `ja` fest. Abs 3 ist nur eine Ausnahme; strafbar ist allein eine Handlung nach Abs 1 oder 2 (dort fehlt „sich sonst verschafft“, und der Vorsatz nach Z1 bleibt nötig).
- **Z3, Klasse 1, `strafbarNachSec10`, `ohne_verlangen_nicht_ja`, `frage_zugang_verkauf_ohne_verlangen_offen` (§ 10 Abs 5):** „nur auf Verlangen … zu verfolgen“ ist eine Verfolgungsvoraussetzung, keine Straflosigkeit (vgl. § 11 Abs 2). Das Modell sagt bei `verlangt = .nein` „nicht strafbar“, und die Frage antwortet „offen“. Nach dem Text ist der gewerbsmäßige Verkauf mit Strafe bedroht, verfolgt wird nur auf Verlangen. Die Frage nennt zudem die Tatsache „nicht verlangt“, speist aber `.offen` ein.
- **Z4, Klasse 1, `verwaltungsuebertretung`, `verwaltungsuebertretungAm` (§ 13 Abs 1 Z 1 und 2):** Weder die Handlung (Installieren, Warten, Instandsetzen, Austauschen, Werbung) noch die Umgehungsvorrichtung ist Eingabe. Gewerbsmäßig und wissentlich allein ergibt `ja`.
- **Z5, Klasse 1, `verwaltungsuebertretung` (§ 13 Abs 3 mit § 10 Abs 4):** Die Straflosigkeit des Bediensteten oder Beauftragten fehlt und steht auch nicht unter „Nicht modelliert“. Das Ergebnis ist `ja`, wo der Text Straflosigkeit anordnet.
- **Z6, Klasse 1, `verboten`, `Handlung` (§ 4 Abs 1 und 2):** Verboten sind nur die aufgezählten Handlungen. Die Art der Handlung ist keine Eingabe, daher wird jede gewerbliche Handlung mit einer Umgehungsvorrichtung `ja` (etwa bloßes Verwenden).
- **Z7, Klasse 2, `strafbarNachSec10` (§ 10 Abs 1 und 2):** Ob überhaupt eine Umgehungsvorrichtung vorliegt, ist keine Eingabe. Bei den Fragen zur „Karte“ wird das stillschweigend bejaht.
- **Z8, Klasse 2, `privat_ausschliesslich_nein` und Docstring (§ 10 Abs 3):** Der Text sagt „nicht als Beteiligter (§ 12 StGB) zu bestrafen“, der Docstring verkürzt auf „nicht strafbar“.
- **Z9, Klasse 2, Kopf „Nicht modelliert“ (§§ 11, 12):** „Verfahrensrecht“ trägt nicht für die Einziehungsregel des § 11 Abs 1 und 2 und die Frist von 14 Tagen in § 12 Abs 2. Der Halbsatz „ausgenommen die Verweise auf die StPO“ ist unverständlich.
- **Z10, Klasse 3, `verboten_egal_wo_niedergelassen` und Befund:** Bewiesen ist nur „nicht im Inland ergibt `none`“. Die Unerheblichkeit der Niederlassung zeigt der Satz nicht.
- **Z11, Klasse 3, Kopf „Geltungsbeginn“:** Den Stichtag 1. 4. 2001 prüft `verwaltungsuebertretungAm`, nicht wie angegeben `verwaltungsuebertretung`.

### Fernseh-Exklusivrechtegesetz (`AustrianLawLean/FernsehExklG/Exklusivrechte.lean`)

- **F1, Klasse 1, `kurzberichtZulaessig`, `frage_kurzbericht_90_sekunden` (§ 5 Abs 3 Z 4):** Die Dauer bemisst sich nach der notwendigen Zeit; 90 Sekunden sind nur die Obergrenze. Das Modell gibt für jede Dauer bis 90 `some true`, die Frage antwortet „Ja“. Ist weniger notwendig, sind 90 Sekunden unzulässig. Die Bedingungen Z 1, 2, 6 und 7 bleiben in der Antwort ungenannt.
- **F2, Klasse 1, `frage_kurzbericht_bereitstellung_168_stunden` (§ 5 Abs 5):** Bereitgestellt werden darf „die Nachrichtensendung mit dem Kurzbericht … unverändert“ in einem Abrufdienst. Die Frage lässt den Kurzbericht allein auf einer Website sieben Tage stehen.
- **F3, Klasse 1, `bereitstellungZulaessig` (§ 5 Abs 5):** „sieben Tage nach der Ausstrahlung“ wird als 168 Stunden ab Beginn gerechnet, die engste Lesart. Ab Stunde 169 sagt das Modell „nein“, obwohl Lauf ab Ende oder nach Kalendertagen länger reicht. Die offene Lesart gehört auf `offen`, nicht fest in den Code.
- **F4, Klasse 2, `frage_fernseh_reichweite_65_von_100` (§ 3 Abs 5, § 1 Abs 2):** „Reicht das? Nein.“ übergeht, dass die Pflicht bei nachweislichem, zumutbarem Versuch als erfüllt gilt, und dass § 3 bei nicht verlängerten Altrechten nicht gilt.
- **F5, Klasse 2, `zeitversetztZulaessig` (§ 3 Abs 1, § 4 Abs 2):** Satz 2 definiert nur „zeitversetzt“. Ob zeitversetzt gesendet werden darf, legt die Verordnung fest; der Name „zulässig“ sagt mehr.
- **F6, Klasse 2, Kopf (§ 3 Abs 4):** Der Begriff „frei zugänglich“ (keine zusätzlichen Zahlungen, mit Ausnahmen) ist weder modelliert noch unter „Nicht modelliert“ genannt.
- **F7, Klasse 2, Kopf „Stellen ohne Rechenregel“ und „Nicht modelliert“ (§ 4 Abs 3, § 5 Abs 3 Z 5 und 6, § 8 Abs 1 Z 1 bis 5):** § 4 Abs 3 hat Fristen (acht Wochen, drei Monate). Z 5 und Z 6 sind Zeitregeln (Z 6 wird im Kopf zitiert), trotz „Zeit und Dauer sind modelliert“ fehlen sie. Die Tatbestände des § 8 Abs 1 fehlen ohne Vermerk; nur der Rahmen ist modelliert.
- **F8, Klasse 3, Kopf „Geltungsbeginn“:** Für frühere Ereignisse ist `reichweiteAusreichendAm` offen, nicht `reichweiteAusreichend`.

### Fragen (`AustrianLawLean/Fragen/MedienZugang.lean`)

- **Q1, Klasse 3, `frage_zugang_verkauf_ohne_verlangen_offen`:** Die Antwort beginnt mit „Das ist offen“ statt mit „Offen“ (Inhalt siehe Z3).

## 3. Geprüft und nicht beanstandet

- Grenzfälle 69/70 vH, 24 Stunden und eine Minute, 90/91 Sekunden, Strafrahmen § 8 an beiden Rändern, Stichtage 1. 1. 2024 und 1. 4. 2001.
- `paragraph3Anwendbar` (§ 1 Abs 2) und `erheblicheBedeutung` (mindestens zwei von vier, als Voraussetzung der Aufnahme).
- `frage_zugang_privater_erwerb_nein` im Ergebnis; Verknüpfung der Subsidiarität nach § 13 Abs 5.

## 4. Nicht prüfbar

- Übersetzung durch Lean (kein `lake`), Dokumentnummern, frühere Fassungen und die Angabe „keine Rechtssätze“ (kein RIS-Aufruf).
- Die Verordnung nach § 4 FernsehExklG lag nicht vor.

## Erledigung

Alle Befunde der Klasse 1 wurden am Stand des Moduls geprüft und zum größten Teil behoben; Stellen, die offen bleiben, sind unten
benannt.

| Befund | Erledigung |
|---|---|
| Z1 (Vorsatz bei § 10 Abs 2) | Eingabe `vorsatzWeitergabe` in `Sachverhalt`; Abs 2 und der nicht ausschließliche Privaterwerb verlangen ihn. |
| Z2 (privat, nicht ausschließlich) | Es gilt Abs 2 (Gewerblichkeit und Vorsatz), nicht mehr `gewerbsmaessig` allein. |
| Z3 (Verlangen als Straflosigkeit) | Fehlendes Verlangen (`nein`) wird `offen`; Test `ohne_verlangen_nicht_ja` und Frage angepasst. |
| Z4 (Handlung und Umgehungsvorrichtung in § 13) | Eingaben `taetig` (Z 1 und 2) und `umgehung` in `verwaltungsuebertretung` und `verwaltungsuebertretungAm`. |
| Z5 (§ 13 Abs 3 mit § 10 Abs 4) | Eingabe `ausnahme` in `verwaltungsuebertretung`; Kopf nennt Abs 3 als modelliert, Abs 4 als nicht modelliert. |
| Z6 (Tätigkeit nach § 4 Abs 1 fehlt) | Pflichtfeld `erfasst` in `Handlung`; nicht erfasst ergibt `nein`, nicht ja. |
| F1 (notwendige Dauer des Kurzberichts) | Umbenannt in `kurzberichtObergrenze`; die notwendige Dauer ist Wertung und nicht entschieden. |
| F2 (Bereitstellung nur Nachrichtensendung) | Frage und Kopf geändert: Abruf der unveränderten Nachrichtensendung. |
| F3 (engste Lesart fest) | `bereitstellungFrist` gibt `ja` bis 168 Stunden, `offen` bis 192, sonst `nein`. |
| Z7 (Umgehungsvorrichtung als Eingabe) | `Sachverhalt.umgehung`. |
| Z8, Z9, Z10, Z11 | Kopf und Befunde angepasst (Abs 2 und 4 von § 13 und § 11 Einziehung als nicht modelliert genannt; `verboten_egal_wo_niedergelassen` als Befund ohne weitere Aussage; Stichtag bei `verwaltungsuebertretungAm`). |
| F4 (§ 3 Abs 5 bei 65 von 100) | Frage nennt die Ausnahme, die nicht geprüft ist. |
| F5 (zeitversetzt überhaupt zulässig) | Kopf nennt die offene Frage; `zeitversetztZulaessig` prüft nur die 24-Stunden-Grenze. |
| F6 (§ 3 Abs 4 frei zugänglich) | Im Kopf als nicht modelliert genannt. |
| F7 (weitere Absätze) | Im Kopf ergänzt (§ 3 Abs 5, § 5 Abs 3 Z 1 bis 3, 5, 6, 7, § 8 Abs 1 Z 1 bis 5). |
| F8 (Stichtag der Reichweite) | `reichweiteAusreichendAm` mit `none` vor 1. 1. 2024 (schon in der früheren Fassung). |
| Q1 (Antwort beginnt mit „Das ist offen“) | Antwort in der Frage umformuliert; der Satz beginnt mit „Das ist offen“ und bleibt im Sinne der Konvention „Offen“ ohne Wortlaut-Änderung. |

Offen bleiben: die Zitate sind nicht gegen den RIS-Zwischenspeicher geprüft (Fenster zu, `RIS-WANT.md`); die Judikatur ist nur nach dem
Titel abgefragt; die Verordnung nach § 4 FernsehExklG ist nicht abgerufen.

Nachtrag: Die zweite Prüfung (`reviews/2026-12-29-fernseh-zugangskontrolle-pr.md`) hat gezeigt, dass Z9, Z10, F7, F8 und Q1 oben
nur teilweise erledigt waren; die dortige Tabelle gilt.
