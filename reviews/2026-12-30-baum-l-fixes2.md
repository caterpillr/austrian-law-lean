# Thema L: zweite Nacharbeit zum Review vom 30. Dezember 2026

Grundlage: `2026-12-30-baum-l-review2.md` (2 K1, 3 K2, 4 K3, 3 K4). Alle zwölf Punkte sind behoben, jeder am Normtext geprüft.
Inoffiziell, keine Rechtsauskunft.

## Je Punkt

| Punkt | Ergebnis |
|---|---|
| 1 Sexualurteil „läuft für sich“ | Behoben, weiter als vorgeschlagen. Neues Blatt `k-sexoffen` („Offen“, vorsichtshalber gemeinsam rechnen, nichts gilt als getilgt) statt der Frage `weitere`; `k-eigen` gilt nur noch neben einer Unterbringung (§ 4 Abs 4). Materialien gelesen, siehe unten. Modell `eigenstaendig` als Lesart gekennzeichnet, Rechnung unverändert. |
| 2 Cybermobbing, Verleumdung | Behoben (§ 66b Abs 1 lit c und d), auch „per Telefon“ und der Vorwurf einer erledigten Straftat (§ 113 StGB). |
| 3 „Zu spät“ trotz früherer Erklärung | Behoben: Frage „schon vorher erklärt und die Höhe genannt?“ (§ 67 Abs 3), neues Blatt `k-pv-erklaert` (§ 366 Abs 1 und 2); „unklar“ führt zu „Offen“. |
| 4 Vorschuss, Dritter | Behoben (§ 373a Abs 5 Satz 2); dazu die Ausschlussgründe nach § 373a Abs 4 Satz 2 mit § 8 Abs 1 VOG (Verweis auf Bild 10). |
| 5 Nicht rechtskräftiges Urteil | Behoben: „Derzeit kein Vorschuss“, nach Rechtskraft noch einmal prüfen. |
| 6 Meldedelikt und Verkürzung | Behoben: Für zu wenig gezahlte Steuer weiter mit Bild 2. |
| 7 § 85 StGB | Behoben: alle Fälle der Z 1 bis 3 samt Z 2a. |
| 8 Beträge | Behoben: „wenn auch die Bilder 9 bis 11 passen“ (auch die Frist). |
| 9 Fragen ablehnen | Behoben (§ 66a Abs 2 Z 2). |
| 10 „ganz oder zum Teil“ | Behoben (§ 29 Abs 3 lit b FinStrG). |
| 11 Verweise | Behoben: `k-keine` auf § 1 TilgG, `k-pb-nein` auf § 66b StPO; `k-jahr` nennt §§ 49a und 49e im Text (ein Kasten hat nur einen Verweis). |
| 12 Terror-Bescheinigung | Behoben (§ 10 Abs 1e StRegG). |

## Zu Punkt 1: Materialien

AB 106 BlgNR XXIV. GP zu Art VIII Z 1 nennt § 4 Abs 4a eine Klarstellung, dass „in Anlehnung an die tilgungsrechtlichen
Vorschriften“ zur Unterbringung „die Verlängerung der Tilgungsfrist in den in § 4a genannten Fällen nicht zur Verhinderung der
Tilgung wegen sonstiger Verurteilungen führt“. „Mehrfachverurteilungen“ wegen Sexualstraftaten „sollen hievon jedoch
ausgenommen sein“. Das spricht für das Modell bei **einem** Sexualurteil neben anderen, aber gegen „jedes für sich“ bei mehreren
Sexualurteilen. Der Gesetzestext sagt beides nicht ausdrücklich. Rechtsprechung dazu haben wir nicht gefunden.

## Pflichttabelle: geänderte und neue Blätter

| Blatt | Alle Merkmale gefragt oder genannt? |
|---|---|
| vorstrafe `k-eigen` | Ja: nur Unterbringung ohne Strafe neben einem weiteren Urteil (§ 4 Abs 4). |
| vorstrafe `k-sexoffen` | Entwarnt nicht. |
| vorstrafe `k-gemeinsam`, `k-kurz` | Ja; Sexualurteile nur, wenn alle vor dem 1. Juni 2009 ausgesprochen wurden. |
| selbstanzeige `k-kein29`, `k-jahr`, `k-entdeckt` | Ja. |
| opfer `k-pb-nein` | Ja: § 66b Abs 1 lit a bis e; „im Zweifel trotzdem fragen“. |
| opfer `k-pv-spaet`, `k-pv-erklaert` | Ja: Schluss des Beweisverfahrens, Erklärung, Höhe. |
| opfer `k-vs-antrag`, `k-vs-exek` | Ja: Abs 1, 2, 4 (Ausschluss), 5, 6 Z 1. Nicht genannt: Einzelrechtsnachfolger, Abs 6 Z 2, Abs 7. |
| opfer `k-p2` bis `k-p12`, `k-p0` | Ja: §§ 84 Abs 1 und 85 StGB, Vorbehalt der Bilder 9 bis 11. |

Die übrigen Blätter stehen unverändert in der Tabelle des Reviews.

## Prüfungen

- Die drei Bildmodule, `Tilgungsfrist` und `Anschluss` bauen mit `--wfail`; die 27 Bilder stimmen mit Lean überein, alle unter 800 pt breit.
- 69 Prüfungen ohne Lean: 68 im ersten Lauf fehlerfrei. `zitate` war rot, weil wörtliche Zitate aus den Erläuterungen nicht im
  RIS stehen; sie sind jetzt sinngemäß wiedergegeben, die Wiederholung von `zitate` ist fehlerfrei. Danach änderten sich nur Kommentare und dieser Bericht.
- `main` (7e3639007) ist eingemischt.
- Nicht gelaufen: Gate, Vollbau, npm-Bau; Seiten nicht im Browser angesehen. Keine Mutation (keine geänderte Modell-Definition).
