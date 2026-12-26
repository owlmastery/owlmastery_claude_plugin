// Draws stories with the script of story.html on a small stand-in for a browser's page, and checks the words.
// scripts/test-story.sh runs it when node is there.
import { readFileSync } from 'node:fs';
import vm from 'node:vm';

const html = readFileSync(process.argv[2], 'utf8');
const script = html.match(/^<script>$([\s\S]*?)^<\/script>$/m)[1];

class Node {
	constructor(tag) {
		Object.assign(this, { tag, kids: [], className: '', dataset: {}, style: { setProperty() {} } });
	}
	append(...kids) {
		this.kids.push(...kids);
	}
	replaceChildren(...kids) {
		this.kids = kids;
	}
	setAttribute() {}
	get children() {
		return this.kids.filter((kid) => kid instanceof Node);
	}
	get firstChild() {
		return this.kids[0];
	}
	get textContent() {
		return this.kids.map((kid) => (kid instanceof Node ? kid.textContent : kid)).join('');
	}
	set textContent(text) {
		this.kids = [String(text)];
	}
	all(tag) {
		return this.children.flatMap((kid) => [...(kid.tag === tag ? [kid] : []), ...kid.all(tag)]);
	}
}

function draw(...parts) {
	const main = new Node('main');
	const data = new Node('script');
	data.textContent = JSON.stringify({ v: 1, title: 'T', lead: 'A **bold** lead', date: '2026-11-27', parts });
	let ready;
	vm.runInNewContext(script, {
		URL,
		document: {
			createElement: (tag) => new Node(tag),
			createElementNS: (_, tag) => new Node(tag),
			getElementById: (id) => (id === 'story' ? main : data)
		},
		addEventListener: (_, run) => (ready = run)
	});
	ready();
	return main;
}

let failed = 0;
const check = (what, ok) => {
	if (!ok) failed++, console.log(`story page: ${what}`);
};
const levels = (putSupport, callResistance) =>
	draw({ type: 'levels', close: 100, hvl: 95, putSupport, callResistance }).textContent;
const inverted = 'Put support is at or above call resistance';
check('says that levels are inverted without a call resistance', !levels(90, null).includes(inverted));
check('says that levels are inverted without a put support', !levels(null, 110).includes(inverted));
check('says that ordinary levels are inverted', !levels(90, 110).includes(inverted));
check('does not say that inverted levels are', levels(110, 110).includes(inverted));
check('could not draw the levels', !levels(90, null).includes('could not be shown'));

const text = draw({ type: 'text', text: 'It **rose**, 2 ** 3 stays.\n\n- a **b**\n- <i>c</i>' });
check('shows the marks of bold words', !text.textContent.includes('**rose') && text.textContent.includes('2 ** 3 stays'));
check('lacks a bold word', text.all('strong').map((e) => e.textContent).join() === 'bold,rose,b');
check('reads a text as HTML', text.textContent.includes('<i>c</i>') && text.all('i').length === 0);
process.exit(failed ? 1 : 0);
