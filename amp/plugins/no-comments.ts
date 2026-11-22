import type { PluginAPI } from '@ampcode/plugin'

export const description = 'After a turn that edits code without running the no-comments skill, sends the agent back once to run it.'

const marker = '[no-comments]'
const codeFile = /\.(ts|tsx|js|jsx|mjs|cjs|vue|svelte|py|rb|go|rs|java|kt|swift|sql|aml|sh)$/

export default function (amp: PluginAPI) {
	amp.on('agent.end', (event) => {
		if (event.status !== 'done' || event.message.startsWith(marker)) return
		const calls = amp.helpers.toolCallsInMessages(event.messages)
		const ranSkill = calls.some(({ call }) => call.tool === 'skill' && call.input.name === 'no-comments')
		const editedCode = calls.some(({ call, result }) =>
			result.status === 'done' &&
			(amp.helpers.filesModifiedByToolCall(call) ?? []).some((uri) => codeFile.test(amp.helpers.filePathFromURI(uri))),
		)
		if (!editedCode || ranSkill) return
		return {
			action: 'continue',
			userMessage: `${marker} You changed code this turn without running no-comments. Load the no-comments skill and run it on the code you changed, then report the result.`,
		}
	})
}
